package com.rfgz.mywiki.modules.wiki.dto;

import lombok.Data;

@Data
public class WikiCategoryOptionResponse {

    private String name;

    private String slug;

    private Long entryCount;
}
