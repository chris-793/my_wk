package com.rfgz.mywiki.modules.wiki.dto;

import java.time.LocalDateTime;
import java.util.List;
import lombok.Data;

@Data
public class EntryDetailResponse {

    private Long id;

    private String title;

    private String slug;

    private String status;

    private Integer currentVersion;

    private String contentMarkdown;

    private String contentHtml;

    private String summary;

    private List<WikiCategoryRefResponse> categories;

    private Long creatorId;

    private Long editorId;

    private List<EntrySummaryResponse> referencedBy;

    private LocalDateTime createdAt;

    private LocalDateTime updatedAt;
}
