package com.rfgz.mywiki.modules.wiki.dto;

import java.util.List;
import lombok.Data;

@Data
public class EntryListResponse {

    private List<EntrySummaryResponse> items;

    private long total;

    private int page;

    private int pageSize;

    private long totalPages;

    private boolean hasNext;
}
