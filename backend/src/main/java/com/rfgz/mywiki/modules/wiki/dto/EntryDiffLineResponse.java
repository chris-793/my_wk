package com.rfgz.mywiki.modules.wiki.dto;

import lombok.Data;

@Data
public class EntryDiffLineResponse {

    private String type;

    private Integer fromLineNo;

    private Integer toLineNo;

    private String content;
}
