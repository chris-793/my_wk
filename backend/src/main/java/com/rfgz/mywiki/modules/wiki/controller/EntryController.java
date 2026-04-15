package com.rfgz.mywiki.modules.wiki.controller;

import com.rfgz.mywiki.common.response.ApiResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryBatchCreateRequest;
import com.rfgz.mywiki.modules.wiki.dto.EntryBatchCreateResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryCompareResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryCreateRequest;
import com.rfgz.mywiki.modules.wiki.dto.EntryDetailResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryListResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryPreviewRequest;
import com.rfgz.mywiki.modules.wiki.dto.EntryPreviewResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryRollbackRequest;
import com.rfgz.mywiki.modules.wiki.dto.EntryUpdateRequest;
import com.rfgz.mywiki.modules.wiki.dto.EntryVersionResponse;
import com.rfgz.mywiki.modules.wiki.dto.WikiCategoryDetailResponse;
import com.rfgz.mywiki.modules.wiki.dto.WikiCategoryOptionResponse;
import com.rfgz.mywiki.modules.wiki.service.EntryService;
import jakarta.validation.Valid;
import java.util.List;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/entries")
public class EntryController {

    private final EntryService entryService;

    public EntryController(EntryService entryService) {
        this.entryService = entryService;
    }

    @PreAuthorize("hasAuthority('entry:create')")
    @PostMapping
    public ApiResponse<EntryDetailResponse> createEntry(@Valid @RequestBody EntryCreateRequest request) {
        return ApiResponse.success("词条创建成功", entryService.createEntry(request));
    }

    @PreAuthorize("hasAuthority('entry:create')")
    @PostMapping("/batch")
    public ApiResponse<EntryBatchCreateResponse> batchCreateEntries(@Valid @RequestBody EntryBatchCreateRequest request) {
        return ApiResponse.success("批量创建词条完成", entryService.batchCreateEntries(request));
    }

    @PreAuthorize("hasAuthority('entry:update')")
    @PutMapping("/{entryId}")
    public ApiResponse<EntryDetailResponse> updateEntry(
        @PathVariable Long entryId,
        @Valid @RequestBody EntryUpdateRequest request
    ) {
        return ApiResponse.success("词条更新成功", entryService.updateEntry(entryId, request));
    }

    @PreAuthorize("hasAuthority('entry:rollback')")
    @PostMapping("/{entryId}/rollback")
    public ApiResponse<EntryDetailResponse> rollbackEntry(
        @PathVariable Long entryId,
        @Valid @RequestBody EntryRollbackRequest request
    ) {
        return ApiResponse.success("词条回滚成功", entryService.rollbackEntry(entryId, request));
    }

    @PreAuthorize("isAuthenticated()")
    @PostMapping("/preview")
    public ApiResponse<EntryPreviewResponse> renderPreview(@RequestBody EntryPreviewRequest request) {
        return ApiResponse.success(entryService.renderPreview(request));
    }

    @GetMapping
    public ApiResponse<EntryListResponse> listEntries(
        @RequestParam(required = false) String keyword,
        @RequestParam(required = false) String category,
        @RequestParam(required = false) String status,
        @RequestParam(required = false) Boolean publishedOnly,
        @RequestParam(defaultValue = "updatedAt") String sortBy,
        @RequestParam(defaultValue = "desc") String sortOrder,
        @RequestParam(defaultValue = "1") Integer page,
        @RequestParam(defaultValue = "8") Integer pageSize
    ) {
        return ApiResponse.success(entryService.listEntries(
            keyword,
            category,
            status,
            publishedOnly,
            sortBy,
            sortOrder,
            page,
            pageSize
        ));
    }

    @GetMapping("/categories")
    public ApiResponse<List<WikiCategoryOptionResponse>> listCategories(
        @RequestParam(required = false) String keyword,
        @RequestParam(defaultValue = "20") Integer limit
    ) {
        return ApiResponse.success(entryService.listCategories(keyword, limit));
    }

    @GetMapping("/categories/slug/{slug}")
    public ApiResponse<WikiCategoryDetailResponse> getCategoryDetail(
        @PathVariable String slug,
        @RequestParam(required = false) String status,
        @RequestParam(required = false) Boolean publishedOnly,
        @RequestParam(defaultValue = "updatedAt") String sortBy,
        @RequestParam(defaultValue = "desc") String sortOrder,
        @RequestParam(defaultValue = "1") Integer page,
        @RequestParam(defaultValue = "12") Integer pageSize
    ) {
        return ApiResponse.success(entryService.getCategoryDetail(
            slug,
            status,
            publishedOnly,
            sortBy,
            sortOrder,
            page,
            pageSize
        ));
    }

    @GetMapping("/{entryId}")
    public ApiResponse<EntryDetailResponse> getEntry(@PathVariable Long entryId) {
        return ApiResponse.success(entryService.getEntryDetail(entryId));
    }

    @GetMapping("/slug/{slug}")
    public ApiResponse<EntryDetailResponse> getEntryBySlug(@PathVariable String slug) {
        return ApiResponse.success(entryService.getEntryDetailBySlug(slug));
    }

    @GetMapping("/{entryId}/versions")
    public ApiResponse<List<EntryVersionResponse>> listVersions(@PathVariable Long entryId) {
        return ApiResponse.success(entryService.listVersions(entryId));
    }

    @GetMapping("/{entryId}/versions/{versionNo}")
    public ApiResponse<EntryDetailResponse> getVersionDetail(
        @PathVariable Long entryId,
        @PathVariable Integer versionNo
    ) {
        return ApiResponse.success(entryService.getEntryVersionDetail(entryId, versionNo));
    }

    @GetMapping("/{entryId}/compare")
    public ApiResponse<EntryCompareResponse> compareVersions(
        @PathVariable Long entryId,
        @RequestParam("from") Integer fromVersionNo,
        @RequestParam("to") Integer toVersionNo
    ) {
        return ApiResponse.success(entryService.compareVersions(entryId, fromVersionNo, toVersionNo));
    }
}
