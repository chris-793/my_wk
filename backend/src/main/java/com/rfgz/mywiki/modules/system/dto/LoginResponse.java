package com.rfgz.mywiki.modules.system.dto;

import java.util.List;
import lombok.Data;

@Data
public class LoginResponse {

    private Long userId;

    private String username;

    private String nickname;

    private List<String> roles;

    private String accessToken;

    private String refreshToken;

    private String tokenType;

    private Long expiresInSeconds;

    private Long refreshExpiresInSeconds;
}
