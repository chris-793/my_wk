package com.rfgz.mywiki.modules.wiki.dto;

import java.util.List;
import lombok.Data;

@Data
public class EntryBatchCreateResponse {

    private String templateSlug;

    private int totalCount;

    private int createdCount;

    private int skippedCount;

    private List<EntryBatchCreateItemResponse> items;
}
