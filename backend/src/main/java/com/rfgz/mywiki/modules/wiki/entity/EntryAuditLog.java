package com.rfgz.mywiki.modules.wiki.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.rfgz.mywiki.common.entity.BaseIdEntity;
import java.time.LocalDateTime;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("entry_audit_log")
public class EntryAuditLog extends BaseIdEntity {

    @TableField("entry_id")
    private Long entryId;

    @TableField("version_id")
    private Long versionId;

    private String action;

    @TableField("operator_id")
    private Long operatorId;

    private String remark;

    @TableField("created_at")
    private LocalDateTime createdAt;
}
