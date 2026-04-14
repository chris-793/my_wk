package com.rfgz.mywiki.modules.wiki.dto;

import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Data
public class EntryRollbackRequest {

    @NotNull(message = "目标版本号不能为空")
    private Integer targetVersionNo;

    @Size(max = 500, message = "回滚说明长度不能超过500")
    private String summary;

    @Size(max = 20, message = "状态长度不能超过20")
    private String status;
}
