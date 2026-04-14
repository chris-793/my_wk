package com.rfgz.mywiki.modules.system.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.rfgz.mywiki.modules.system.dto.LoginRequest;
import com.rfgz.mywiki.modules.system.dto.LoginResponse;
import com.rfgz.mywiki.modules.system.dto.LogoutRequest;
import com.rfgz.mywiki.modules.system.dto.RefreshTokenRequest;
import com.rfgz.mywiki.modules.system.dto.RegisterRequest;
import com.rfgz.mywiki.modules.system.dto.UserProfileResponse;
import com.rfgz.mywiki.modules.system.entity.AppUser;

public interface AppUserService extends IService<AppUser> {

    UserProfileResponse register(RegisterRequest request);

    LoginResponse login(LoginRequest request);

    LoginResponse refreshToken(RefreshTokenRequest request);

    void logout(String authorizationHeader, LogoutRequest request);

    UserProfileResponse getProfile(Long userId);

    UserProfileResponse getCurrentProfile();
}
