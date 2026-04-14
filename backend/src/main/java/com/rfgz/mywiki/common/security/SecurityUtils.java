package com.rfgz.mywiki.common.security;

import com.rfgz.mywiki.common.exception.BizException;
import org.springframework.security.authentication.AnonymousAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;

public final class SecurityUtils {

    private SecurityUtils() {
    }

    public static Long getCurrentUserId() {
        Object principal = getPrincipal();
        if (principal instanceof SecurityUserDetails) {
            SecurityUserDetails userDetails = (SecurityUserDetails) principal;
            return userDetails.getId();
        }
        throw new BizException("当前未登录");
    }

    public static String getCurrentUsername() {
        Object principal = getPrincipal();
        if (principal instanceof SecurityUserDetails) {
            SecurityUserDetails userDetails = (SecurityUserDetails) principal;
            return userDetails.getUsername();
        }
        throw new BizException("当前未登录");
    }

    private static Object getPrincipal() {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication == null || !authentication.isAuthenticated() || authentication instanceof AnonymousAuthenticationToken) {
            throw new BizException("当前未登录");
        }
        return authentication.getPrincipal();
    }
}
