package com.rfgz.mywiki.modules.wiki.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import java.util.List;
import lombok.Data;

@Data
public class EntryBatchCreateItemRequest {

    @NotBlank(message = "词条标题不能为空")
    @Size(max = 200, message = "词条标题长度不能超过200")
    private String title;

    @Size(max = 200, message = "slug 长度不能超过200")
    private String slug;

    @Size(max = 500, message = "修改说明长度不能超过500")
    private String summary;

    private List<@Size(max = 50, message = "分类名称长度不能超过50") String> categories;
}
