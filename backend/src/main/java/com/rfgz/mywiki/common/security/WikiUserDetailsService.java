package com.rfgz.mywiki.common.security;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.rfgz.mywiki.modules.system.entity.AppUser;
import com.rfgz.mywiki.modules.system.entity.AppUserRole;
import com.rfgz.mywiki.modules.system.entity.SysPermission;
import com.rfgz.mywiki.modules.system.entity.SysRole;
import com.rfgz.mywiki.modules.system.entity.SysRolePermission;
import com.rfgz.mywiki.modules.system.mapper.AppUserMapper;
import com.rfgz.mywiki.modules.system.mapper.AppUserRoleMapper;
import com.rfgz.mywiki.modules.system.mapper.SysPermissionMapper;
import com.rfgz.mywiki.modules.system.mapper.SysRoleMapper;
import com.rfgz.mywiki.modules.system.mapper.SysRolePermissionMapper;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

@Service
public class WikiUserDetailsService implements UserDetailsService {

    private final AppUserMapper appUserMapper;
    private final AppUserRoleMapper appUserRoleMapper;
    private final SysRoleMapper sysRoleMapper;
    private final SysRolePermissionMapper sysRolePermissionMapper;
    private final SysPermissionMapper sysPermissionMapper;

    public WikiUserDetailsService(
        AppUserMapper appUserMapper,
        AppUserRoleMapper appUserRoleMapper,
        SysRoleMapper sysRoleMapper,
        SysRolePermissionMapper sysRolePermissionMapper,
        SysPermissionMapper sysPermissionMapper
    ) {
        this.appUserMapper = appUserMapper;
        this.appUserRoleMapper = appUserRoleMapper;
        this.sysRoleMapper = sysRoleMapper;
        this.sysRolePermissionMapper = sysRolePermissionMapper;
        this.sysPermissionMapper = sysPermissionMapper;
    }

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        AppUser user = appUserMapper.selectOne(
            new LambdaQueryWrapper<AppUser>().eq(AppUser::getUsername, username)
        );
        if (user == null) {
            throw new UsernameNotFoundException("用户不存在");
        }

        Set<String> authorities = new LinkedHashSet<>();
        List<AppUserRole> userRoles = appUserRoleMapper.selectList(
            new LambdaQueryWrapper<AppUserRole>().eq(AppUserRole::getUserId, user.getId())
        );

        if (!userRoles.isEmpty()) {
            List<Long> roleIds = userRoles.stream().map(AppUserRole::getRoleId).toList();
            List<SysRole> roles = sysRoleMapper.selectBatchIds(roleIds);
            roles.forEach(role -> authorities.add("ROLE_" + role.getCode()));

            List<SysRolePermission> rolePermissions = sysRolePermissionMapper.selectList(
                new LambdaQueryWrapper<SysRolePermission>().in(SysRolePermission::getRoleId, roleIds)
            );
            if (!rolePermissions.isEmpty()) {
                List<Long> permissionIds = rolePermissions.stream()
                    .map(SysRolePermission::getPermissionId)
                    .distinct()
                    .toList();
                List<SysPermission> permissions = sysPermissionMapper.selectBatchIds(permissionIds);
                permissions.forEach(permission -> authorities.add(permission.getCode()));
            }
        }

        List<SimpleGrantedAuthority> grantedAuthorities = new ArrayList<>();
        authorities.forEach(authority -> grantedAuthorities.add(new SimpleGrantedAuthority(authority)));

        return new SecurityUserDetails(
            user.getId(),
            user.getUsername(),
            user.getPasswordHash(),
            user.getStatus(),
            grantedAuthorities
        );
    }
}
