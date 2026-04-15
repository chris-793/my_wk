package com.rfgz.mywiki.modules.wiki.dto;

import java.util.List;
import lombok.Data;

@Data
public class WikiCategoryDetailResponse {

    private String name;

    private String slug;

    private long entryCount;

    private List<EntrySummaryResponse> items;

    private int page;

    private int pageSize;

    private long totalPages;

    private boolean hasNext;
}
