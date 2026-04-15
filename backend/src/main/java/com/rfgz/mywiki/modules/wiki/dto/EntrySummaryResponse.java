package com.rfgz.mywiki.modules.wiki.dto;

import java.time.LocalDateTime;
import java.util.List;
import lombok.Data;

@Data
public class EntrySummaryResponse {

    private Long id;

    private String title;

    private String slug;

    private String status;

    private Integer currentVersion;

    private String summary;

    private List<WikiCategoryRefResponse> categories;

    private LocalDateTime updatedAt;
}
