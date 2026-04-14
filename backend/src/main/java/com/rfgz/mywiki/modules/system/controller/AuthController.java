package com.rfgz.mywiki.modules.system.controller;

import com.rfgz.mywiki.common.response.ApiResponse;
import com.rfgz.mywiki.modules.system.dto.LoginRequest;
import com.rfgz.mywiki.modules.system.dto.LoginResponse;
import com.rfgz.mywiki.modules.system.dto.LogoutRequest;
import com.rfgz.mywiki.modules.system.dto.RefreshTokenRequest;
import com.rfgz.mywiki.modules.system.dto.RegisterRequest;
import com.rfgz.mywiki.modules.system.dto.UserProfileResponse;
import com.rfgz.mywiki.modules.system.service.AppUserService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class AuthController {

    private final AppUserService appUserService;

    public AuthController(AppUserService appUserService) {
        this.appUserService = appUserService;
    }

    @PostMapping("/auth/register")
    public ApiResponse<UserProfileResponse> register(@Valid @RequestBody RegisterRequest request) {
        return ApiResponse.success("注册成功", appUserService.register(request));
    }

    @PostMapping("/auth/login")
    public ApiResponse<LoginResponse> login(@Valid @RequestBody LoginRequest request) {
        return ApiResponse.success("登录成功", appUserService.login(request));
    }

    @PostMapping("/auth/refresh")
    public ApiResponse<LoginResponse> refresh(@Valid @RequestBody RefreshTokenRequest request) {
        return ApiResponse.success("刷新成功", appUserService.refreshToken(request));
    }

    @PostMapping("/auth/logout")
    public ApiResponse<Void> logout(
        HttpServletRequest httpServletRequest,
        @RequestBody(required = false) LogoutRequest request
    ) {
        appUserService.logout(httpServletRequest.getHeader("Authorization"), request);
        return ApiResponse.success("退出成功", null);
    }

    @GetMapping("/auth/me")
    public ApiResponse<UserProfileResponse> getCurrentUserProfile() {
        return ApiResponse.success(appUserService.getCurrentProfile());
    }

    @PreAuthorize("hasRole('ADMIN')")
    @GetMapping("/users/{userId}")
    public ApiResponse<UserProfileResponse> getUserProfile(@PathVariable Long userId) {
        return ApiResponse.success(appUserService.getProfile(userId));
    }
}
