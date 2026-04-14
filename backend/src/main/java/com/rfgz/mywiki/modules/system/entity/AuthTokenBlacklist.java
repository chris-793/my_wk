package com.rfgz.mywiki.modules.system.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.rfgz.mywiki.common.entity.BaseIdEntity;
import java.time.LocalDateTime;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("auth_token_blacklist")
public class AuthTokenBlacklist extends BaseIdEntity {

    @TableField("token_id")
    private String tokenId;

    @TableField("expires_at")
    private LocalDateTime expiresAt;

    private String reason;

    @TableField("created_at")
    private LocalDateTime createdAt;
}
