package com.rfgz.mywiki.modules.wiki.dto;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.Size;
import java.util.List;
import lombok.Data;

@Data
public class EntryBatchCreateRequest {

    @NotBlank(message = "模板 slug 不能为空")
    @Size(max = 200, message = "模板 slug 长度不能超过200")
    private String templateSlug;

    @Size(max = 20, message = "状态长度不能超过20")
    private String status;

    @NotEmpty(message = "批量创建列表不能为空")
    @Valid
    private List<EntryBatchCreateItemRequest> items;
}
