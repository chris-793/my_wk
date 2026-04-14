package com.rfgz.mywiki.modules.wiki.dto;

import lombok.Data;

@Data
public class EntryBatchCreateItemResponse {

    private Long entryId;

    private String title;

    private String slug;

    private String result;

    private String message;
}
