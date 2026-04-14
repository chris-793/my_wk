package com.rfgz.mywiki.modules.wiki.entity;

import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableName;
import com.rfgz.mywiki.common.config.handler.JsonbTypeHandler;
import com.rfgz.mywiki.common.entity.BaseIdEntity;
import java.time.LocalDateTime;
import java.util.Map;
import lombok.Data;
import lombok.EqualsAndHashCode;

@Data
@EqualsAndHashCode(callSuper = true)
@TableName(value = "entry_version", autoResultMap = true)
public class EntryVersion extends BaseIdEntity {

    @TableField("entry_id")
    private Long entryId;

    @TableField("version_no")
    private Integer versionNo;

    @TableField("title_snapshot")
    private String titleSnapshot;

    @TableField("content_markdown")
    private String contentMarkdown;

    @TableField("content_html")
    private String contentHtml;

    private String summary;

    @TableField(value = "diff_json", typeHandler = JsonbTypeHandler.class)
    private Map<String, Object> diffJson;

    @TableField("editor_id")
    private Long editorId;

    @TableField("is_rollback")
    private Boolean isRollback;

    @TableField("source_version_id")
    private Long sourceVersionId;

    @TableField("created_at")
    private LocalDateTime createdAt;
}
