package com.rfgz.mywiki.common.security.filter;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.rfgz.mywiki.common.security.JwtService;
import com.rfgz.mywiki.common.security.SecurityUserDetails;
import com.rfgz.mywiki.common.security.WikiUserDetailsService;
import com.rfgz.mywiki.modules.system.entity.AuthTokenBlacklist;
import com.rfgz.mywiki.modules.system.mapper.AuthTokenBlacklistMapper;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.filter.OncePerRequestFilter;

@Component
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    private final JwtService jwtService;
    private final WikiUserDetailsService wikiUserDetailsService;
    private final AuthTokenBlacklistMapper authTokenBlacklistMapper;

    public JwtAuthenticationFilter(
        JwtService jwtService,
        WikiUserDetailsService wikiUserDetailsService,
        AuthTokenBlacklistMapper authTokenBlacklistMapper
    ) {
        this.jwtService = jwtService;
        this.wikiUserDetailsService = wikiUserDetailsService;
        this.authTokenBlacklistMapper = authTokenBlacklistMapper;
    }

    @Override
    protected void doFilterInternal(
        HttpServletRequest request,
        HttpServletResponse response,
        FilterChain filterChain
    ) throws ServletException, IOException {
        String authorizationHeader = request.getHeader("Authorization");
        if (!StringUtils.hasText(authorizationHeader) || !authorizationHeader.startsWith("Bearer ")) {
            filterChain.doFilter(request, response);
            return;
        }

        String jwt = authorizationHeader.substring(7);
        String username;
        try {
            if (!"access".equals(jwtService.extractTokenType(jwt))) {
                filterChain.doFilter(request, response);
                return;
            }
            String tokenId = jwtService.extractTokenId(jwt);
            boolean blacklisted = authTokenBlacklistMapper.selectCount(
                new LambdaQueryWrapper<AuthTokenBlacklist>().eq(AuthTokenBlacklist::getTokenId, tokenId)
            ) > 0;
            if (blacklisted) {
                filterChain.doFilter(request, response);
                return;
            }
            username = jwtService.extractUsername(jwt);
        } catch (Exception exception) {
            filterChain.doFilter(request, response);
            return;
        }

        if (StringUtils.hasText(username) && SecurityContextHolder.getContext().getAuthentication() == null) {
            SecurityUserDetails userDetails = (SecurityUserDetails) wikiUserDetailsService.loadUserByUsername(username);
            if (jwtService.isTokenValid(jwt, userDetails, "access")) {
                UsernamePasswordAuthenticationToken authenticationToken = new UsernamePasswordAuthenticationToken(
                    userDetails,
                    null,
                    userDetails.getAuthorities()
                );
                authenticationToken.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
                SecurityContextHolder.getContext().setAuthentication(authenticationToken);
            }
        }

        filterChain.doFilter(request, response);
    }
}
