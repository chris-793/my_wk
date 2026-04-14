package com.rfgz.mywiki.modules.system.dto;

import java.util.List;
import lombok.Data;

@Data
public class UserProfileResponse {

    private Long id;

    private String username;

    private String nickname;

    private String email;

    private String status;

    private List<String> roles;

    private List<String> permissions;
}
