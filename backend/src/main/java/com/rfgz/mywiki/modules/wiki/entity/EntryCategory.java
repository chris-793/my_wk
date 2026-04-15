package com.rfgz.mywiki.modules.wiki.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.rfgz.mywiki.common.entity.BaseIdEntity;
import java.time.LocalDateTime;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName("entry_category")
public class EntryCategory extends BaseIdEntity {

    @TableField("entry_id")
    private Long entryId;

    @TableField("category_id")
    private Long categoryId;

    @TableField("created_at")
    private LocalDateTime createdAt;
}
