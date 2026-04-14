package com.rfgz.mywiki.modules.wiki.dto;

import java.util.List;
import lombok.Data;

@Data
public class EntryCompareResponse {

    private Long entryId;

    private Integer fromVersion;

    private Integer toVersion;

    private String fromTitle;

    private String toTitle;

    private Boolean titleChanged;

    private Integer addedLines;

    private Integer removedLines;

    private Integer unchangedLines;

    private List<EntryDiffLineResponse> diffLines;
}
