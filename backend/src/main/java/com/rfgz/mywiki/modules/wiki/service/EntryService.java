package com.rfgz.mywiki.modules.wiki.service;

import com.baomidou.mybatisplus.extension.service.IService;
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
import com.rfgz.mywiki.modules.wiki.entity.Entry;
import java.util.List;

public interface EntryService extends IService<Entry> {

    EntryDetailResponse createEntry(EntryCreateRequest request);

    EntryBatchCreateResponse batchCreateEntries(EntryBatchCreateRequest request);

    EntryDetailResponse updateEntry(Long entryId, EntryUpdateRequest request);

    EntryDetailResponse rollbackEntry(Long entryId, EntryRollbackRequest request);

    EntryDetailResponse getEntryDetail(Long entryId);

    EntryDetailResponse getEntryDetailBySlug(String slug);

    EntryDetailResponse getEntryVersionDetail(Long entryId, Integer versionNo);

    EntryCompareResponse compareVersions(Long entryId, Integer fromVersionNo, Integer toVersionNo);

    EntryPreviewResponse renderPreview(EntryPreviewRequest request);

    EntryListResponse listEntries(
        String keyword,
        String category,
        String status,
        Boolean publishedOnly,
        String sortBy,
        String sortOrder,
        Integer page,
        Integer pageSize
    );

    List<WikiCategoryOptionResponse> listCategories(String keyword, Integer limit);

    WikiCategoryDetailResponse getCategoryDetail(
        String slug,
        String status,
        Boolean publishedOnly,
        String sortBy,
        String sortOrder,
        Integer page,
        Integer pageSize
    );

    List<EntryVersionResponse> listVersions(Long entryId);
}
