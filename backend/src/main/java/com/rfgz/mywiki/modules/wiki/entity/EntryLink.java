package com.rfgz.mywiki.modules.wiki.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.rfgz.mywiki.common.entity.BaseIdEntity;
import java.time.LocalDateTime;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("entry_link")
public class EntryLink extends BaseIdEntity {

    @TableField("entry_id")
    private Long entryId;

    @TableField("linked_entry_title")
    private String linkedEntryTitle;

    @TableField("linked_entry_id")
    private Long linkedEntryId;

    @TableField("created_at")
    private LocalDateTime createdAt;
}
