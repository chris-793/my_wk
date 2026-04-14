package com.rfgz.mywiki.modules.wiki.dto;

import java.time.LocalDateTime;
import lombok.Data;

@Data
public class EntryVersionResponse {

    private Long id;

    private Long entryId;

    private Integer versionNo;

    private String titleSnapshot;

    private String summary;

    private Long editorId;

    private Boolean isRollback;

    private Long sourceVersionId;

    private LocalDateTime createdAt;
}
