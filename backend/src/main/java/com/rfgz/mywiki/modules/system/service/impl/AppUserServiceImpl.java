package com.rfgz.mywiki.modules.system.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.rfgz.mywiki.common.exception.BizException;
import com.rfgz.mywiki.common.security.JwtProperties;
import com.rfgz.mywiki.common.security.JwtService;
import com.rfgz.mywiki.common.security.SecurityUserDetails;
import com.rfgz.mywiki.common.security.SecurityUtils;
import com.rfgz.mywiki.modules.system.dto.LoginRequest;
import com.rfgz.mywiki.modules.system.dto.LoginResponse;
import com.rfgz.mywiki.modules.system.dto.LogoutRequest;
import com.rfgz.mywiki.modules.system.dto.RefreshTokenRequest;
import com.rfgz.mywiki.modules.system.dto.RegisterRequest;
import com.rfgz.mywiki.modules.system.dto.UserProfileResponse;
import com.rfgz.mywiki.modules.system.entity.AppUser;
import com.rfgz.mywiki.modules.system.entity.AppUserRole;
import com.rfgz.mywiki.modules.system.entity.AuthRefreshToken;
import com.rfgz.mywiki.modules.system.entity.AuthTokenBlacklist;
import com.rfgz.mywiki.modules.system.entity.SysPermission;
import com.rfgz.mywiki.modules.system.entity.SysRole;
import com.rfgz.mywiki.modules.system.entity.SysRolePermission;
import com.rfgz.mywiki.modules.system.mapper.AppUserMapper;
import com.rfgz.mywiki.modules.system.mapper.AppUserRoleMapper;
import com.rfgz.mywiki.modules.system.mapper.AuthRefreshTokenMapper;
import com.rfgz.mywiki.modules.system.mapper.AuthTokenBlacklistMapper;
import com.rfgz.mywiki.modules.system.mapper.SysPermissionMapper;
import com.rfgz.mywiki.modules.system.mapper.SysRoleMapper;
import com.rfgz.mywiki.modules.system.mapper.SysRolePermissionMapper;
import com.rfgz.mywiki.modules.system.service.AppUserService;
import java.time.LocalDateTime;
import java.time.ZoneOffset;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.UUID;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

@Service
public class AppUserServiceImpl extends ServiceImpl<AppUserMapper, AppUser> implements AppUserService {

    private static final String ROLE_EDITOR = "EDITOR";

    private final AppUserRoleMapper appUserRoleMapper;
    private final AuthRefreshTokenMapper authRefreshTokenMapper;
    private final AuthTokenBlacklistMapper authTokenBlacklistMapper;
    private final SysRoleMapper sysRoleMapper;
    private final SysRolePermissionMapper sysRolePermissionMapper;
    private final SysPermissionMapper sysPermissionMapper;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;
    private final JwtProperties jwtProperties;

    /** 初始化用户服务所需的持久层与鉴权依赖。 */
    public AppUserServiceImpl(
        AppUserRoleMapper appUserRoleMapper,
        AuthRefreshTokenMapper authRefreshTokenMapper,
        AuthTokenBlacklistMapper authTokenBlacklistMapper,
        SysRoleMapper sysRoleMapper,
        SysRolePermissionMapper sysRolePermissionMapper,
        SysPermissionMapper sysPermissionMapper,
        PasswordEncoder passwordEncoder,
        JwtService jwtService,
        JwtProperties jwtProperties
    ) {
        this.appUserRoleMapper = appUserRoleMapper;
        this.authRefreshTokenMapper = authRefreshTokenMapper;
        this.authTokenBlacklistMapper = authTokenBlacklistMapper;
        this.sysRoleMapper = sysRoleMapper;
        this.sysRolePermissionMapper = sysRolePermissionMapper;
        this.sysPermissionMapper = sysPermissionMapper;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
        this.jwtProperties = jwtProperties;
    }

    @Override
    @Transactional
    /** 注册新用户并授予默认编辑角色。 */
    public UserProfileResponse register(RegisterRequest request) {
        AppUser existedUser = lambdaQuery()
            .eq(AppUser::getUsername, request.getUsername())
            .one();
        if (existedUser != null) {
            throw new BizException("用户名已存在");
        }

        if (StringUtils.hasText(request.getEmail())) {
            AppUser existedEmailUser = lambdaQuery()
                .eq(AppUser::getEmail, request.getEmail())
                .one();
            if (existedEmailUser != null) {
                throw new BizException("邮箱已被使用");
            }
        }

        LocalDateTime now = LocalDateTime.now();
        AppUser user = new AppUser();
        user.setUsername(request.getUsername());
        user.setPasswordHash(passwordEncoder.encode(request.getPassword()));
        user.setNickname(request.getNickname());
        user.setEmail(request.getEmail());
        user.setStatus("ACTIVE");
        user.setCreatedAt(now);
        user.setUpdatedAt(now);
        save(user);

        SysRole editorRole = sysRoleMapper.selectOne(
            new LambdaQueryWrapper<SysRole>().eq(SysRole::getCode, ROLE_EDITOR)
        );
        if (editorRole != null) {
            AppUserRole userRole = new AppUserRole();
            userRole.setUserId(user.getId());
            userRole.setRoleId(editorRole.getId());
            userRole.setCreatedAt(now);
            appUserRoleMapper.insert(userRole);
        }

        return buildUserProfile(user);
    }

    @Override
    @Transactional
    /** 校验用户名密码并签发新的登录凭证。 */
    public LoginResponse login(LoginRequest request) {
        AppUser user = lambdaQuery()
            .eq(AppUser::getUsername, request.getUsername())
            .one();
        if (user == null || !passwordEncoder.matches(request.getPassword(), user.getPasswordHash())) {
            throw new BizException("用户名或密码错误");
        }
        if (!"ACTIVE".equals(user.getStatus())) {
            throw new BizException("当前用户状态不可登录");
        }

        return buildLoginResponse(user, buildSecurityUser(user));
    }

    @Override
    @Transactional
    /** 使用刷新令牌轮换一组新的访问凭证。 */
    public LoginResponse refreshToken(RefreshTokenRequest request) {
        String refreshToken = request.getRefreshToken();
        if (!"refresh".equals(safeExtractTokenType(refreshToken))) {
            throw new BizException("refresh token 类型不正确");
        }

        String tokenId = jwtService.extractTokenId(refreshToken);
        AuthRefreshToken refreshTokenRecord = authRefreshTokenMapper.selectOne(
            new LambdaQueryWrapper<AuthRefreshToken>().eq(AuthRefreshToken::getTokenId, tokenId)
        );
        if (refreshTokenRecord == null || refreshTokenRecord.getRevokedAt() != null) {
            throw new BizException("refresh token 已失效");
        }
        if (refreshTokenRecord.getExpiresAt().isBefore(LocalDateTime.now())) {
            throw new BizException("refresh token 已过期");
        }

        AppUser user = getById(refreshTokenRecord.getUserId());
        if (user == null || !"ACTIVE".equals(user.getStatus())) {
            throw new BizException("用户不存在或状态不可用");
        }

        SecurityUserDetails userDetails = buildSecurityUser(user);
        if (!jwtService.isTokenValid(refreshToken, userDetails, "refresh")) {
            throw new BizException("refresh token 校验失败");
        }

        revokeRefreshTokenRecord(refreshTokenRecord, LocalDateTime.now());
        return buildLoginResponse(user, userDetails);
    }

    @Override
    @Transactional
    /** 注销当前会话，并回收访问令牌与刷新令牌。 */
    public void logout(String authorizationHeader, LogoutRequest request) {
        LocalDateTime now = LocalDateTime.now();
        String accessToken = extractBearerToken(authorizationHeader);
        if (StringUtils.hasText(accessToken)) {
            blacklistAccessToken(accessToken, now);
        }

        if (request != null && StringUtils.hasText(request.getRefreshToken())) {
            revokeRefreshToken(request.getRefreshToken(), now);
        }
    }

    @Override
    /** 按用户 ID 查询对外展示的用户资料。 */
    public UserProfileResponse getProfile(Long userId) {
        AppUser user = getById(userId);
        if (user == null) {
            throw new BizException("用户不存在");
        }
        return buildUserProfile(user);
    }

    @Override
    /** 获取当前登录用户的资料信息。 */
    public UserProfileResponse getCurrentProfile() {
        return getProfile(SecurityUtils.getCurrentUserId());
    }

    /** 组装用户资料响应，并附带角色与权限。 */
    private UserProfileResponse buildUserProfile(AppUser user) {
        UserProfileResponse response = new UserProfileResponse();
        response.setId(user.getId());
        response.setUsername(user.getUsername());
        response.setNickname(user.getNickname());
        response.setEmail(user.getEmail());
        response.setStatus(user.getStatus());
        response.setRoles(findRoleCodesByUserId(user.getId()));
        response.setPermissions(findPermissionCodesByUserId(user.getId()));
        return response;
    }

    /** 生成登录响应并持久化刷新令牌记录。 */
    private LoginResponse buildLoginResponse(AppUser user, SecurityUserDetails userDetails) {
        String accessTokenId = UUID.randomUUID().toString();
        String refreshTokenId = UUID.randomUUID().toString();
        String accessToken = jwtService.generateAccessToken(userDetails, accessTokenId);
        String refreshToken = jwtService.generateRefreshToken(userDetails, refreshTokenId);

        LocalDateTime now = LocalDateTime.now();
        AuthRefreshToken refreshTokenRecord = new AuthRefreshToken();
        refreshTokenRecord.setUserId(user.getId());
        refreshTokenRecord.setTokenId(refreshTokenId);
        refreshTokenRecord.setExpiresAt(LocalDateTime.ofInstant(jwtService.extractExpiration(refreshToken), ZoneOffset.UTC));
        refreshTokenRecord.setCreatedAt(now);
        refreshTokenRecord.setUpdatedAt(now);
        authRefreshTokenMapper.insert(refreshTokenRecord);

        LoginResponse response = new LoginResponse();
        response.setUserId(user.getId());
        response.setUsername(user.getUsername());
        response.setNickname(user.getNickname());
        response.setRoles(findRoleCodesByUserId(user.getId()));
        response.setAccessToken(accessToken);
        response.setRefreshToken(refreshToken);
        response.setTokenType("Bearer");
        response.setExpiresInSeconds(jwtProperties.getExpirationMinutes() * 60);
        response.setRefreshExpiresInSeconds(jwtProperties.getRefreshExpirationDays() * 24 * 60 * 60);
        return response;
    }

    /** 查询用户绑定的全部角色编码。 */
    private List<String> findRoleCodesByUserId(Long userId) {
        List<AppUserRole> userRoles = appUserRoleMapper.selectList(
            new LambdaQueryWrapper<AppUserRole>().eq(AppUserRole::getUserId, userId)
        );
        if (userRoles.isEmpty()) {
            return List.of();
        }

        List<Long> roleIds = userRoles.stream()
            .map(AppUserRole::getRoleId)
            .toList();

        return sysRoleMapper.selectBatchIds(roleIds).stream()
            .map(SysRole::getCode)
            .sorted()
            .toList();
    }

    /** 汇总用户通过角色拥有的全部权限编码。 */
    private List<String> findPermissionCodesByUserId(Long userId) {
        List<AppUserRole> userRoles = appUserRoleMapper.selectList(
            new LambdaQueryWrapper<AppUserRole>().eq(AppUserRole::getUserId, userId)
        );
        if (userRoles.isEmpty()) {
            return List.of();
        }

        List<Long> roleIds = userRoles.stream()
            .map(AppUserRole::getRoleId)
            .toList();

        List<SysRolePermission> rolePermissions = sysRolePermissionMapper.selectList(
            new LambdaQueryWrapper<SysRolePermission>().in(SysRolePermission::getRoleId, roleIds)
        );
        if (rolePermissions.isEmpty()) {
            return List.of();
        }

        List<Long> permissionIds = rolePermissions.stream()
            .map(SysRolePermission::getPermissionId)
            .distinct()
            .toList();

        return sysPermissionMapper.selectBatchIds(permissionIds).stream()
            .map(SysPermission::getCode)
            .sorted()
            .toList();
    }

    /** 将用户信息转换为 Spring Security 认证主体。 */
    private SecurityUserDetails buildSecurityUser(AppUser user) {
        List<String> roleCodes = findRoleCodesByUserId(user.getId());
        List<String> permissionCodes = findPermissionCodesByUserId(user.getId());
        Set<SimpleGrantedAuthority> authorities = new LinkedHashSet<>();
        roleCodes.forEach(roleCode -> authorities.add(new SimpleGrantedAuthority("ROLE_" + roleCode)));
        permissionCodes.forEach(permissionCode -> authorities.add(new SimpleGrantedAuthority(permissionCode)));
        return new SecurityUserDetails(
            user.getId(),
            user.getUsername(),
            user.getPasswordHash(),
            user.getStatus(),
            authorities
        );
    }

    /** 将访问令牌加入黑名单，阻止其继续使用。 */
    private void blacklistAccessToken(String accessToken, LocalDateTime now) {
        try {
            if (!"access".equals(jwtService.extractTokenType(accessToken))) {
                return;
            }
            String tokenId = jwtService.extractTokenId(accessToken);
            boolean exists = authTokenBlacklistMapper.selectCount(
                new LambdaQueryWrapper<AuthTokenBlacklist>().eq(AuthTokenBlacklist::getTokenId, tokenId)
            ) > 0;
            if (exists) {
                return;
            }

            AuthTokenBlacklist blacklist = new AuthTokenBlacklist();
            blacklist.setTokenId(tokenId);
            blacklist.setExpiresAt(LocalDateTime.ofInstant(jwtService.extractExpiration(accessToken), ZoneOffset.UTC));
            blacklist.setReason("LOGOUT");
            blacklist.setCreatedAt(now);
            authTokenBlacklistMapper.insert(blacklist);
        } catch (Exception ignored) {
        }
    }

    /** 根据令牌值查找并撤销刷新令牌记录。 */
    private void revokeRefreshToken(String refreshToken, LocalDateTime now) {
        try {
            if (!"refresh".equals(jwtService.extractTokenType(refreshToken))) {
                return;
            }
            String tokenId = jwtService.extractTokenId(refreshToken);
            AuthRefreshToken refreshTokenRecord = authRefreshTokenMapper.selectOne(
                new LambdaQueryWrapper<AuthRefreshToken>().eq(AuthRefreshToken::getTokenId, tokenId)
            );
            if (refreshTokenRecord != null && refreshTokenRecord.getRevokedAt() == null) {
                revokeRefreshTokenRecord(refreshTokenRecord, now);
            }
        } catch (Exception ignored) {
        }
    }

    /** 标记刷新令牌为已撤销状态。 */
    private void revokeRefreshTokenRecord(AuthRefreshToken refreshTokenRecord, LocalDateTime now) {
        refreshTokenRecord.setRevokedAt(now);
        refreshTokenRecord.setUpdatedAt(now);
        authRefreshTokenMapper.updateById(refreshTokenRecord);
    }

    /** 从 Authorization 头中提取 Bearer Token。 */
    private String extractBearerToken(String authorizationHeader) {
        if (!StringUtils.hasText(authorizationHeader) || !authorizationHeader.startsWith("Bearer ")) {
            return null;
        }
        return authorizationHeader.substring(7);
    }

    /** 安全解析 token 类型，失败时统一抛出业务异常。 */
    private String safeExtractTokenType(String token) {
        try {
            return jwtService.extractTokenType(token);
        } catch (Exception exception) {
            throw new BizException("token 无效");
        }
    }
}
