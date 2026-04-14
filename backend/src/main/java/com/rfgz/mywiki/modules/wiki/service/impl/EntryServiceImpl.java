package com.rfgz.mywiki.modules.wiki.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.rfgz.mywiki.common.exception.BizException;
import com.rfgz.mywiki.common.security.SecurityUtils;
import com.rfgz.mywiki.modules.wiki.dto.EntryBatchCreateItemRequest;
import com.rfgz.mywiki.modules.wiki.dto.EntryBatchCreateItemResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryBatchCreateRequest;
import com.rfgz.mywiki.modules.wiki.dto.EntryBatchCreateResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryCompareResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryCreateRequest;
import com.rfgz.mywiki.modules.wiki.dto.EntryDetailResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryDiffLineResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryListResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryPreviewRequest;
import com.rfgz.mywiki.modules.wiki.dto.EntryPreviewResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryRollbackRequest;
import com.rfgz.mywiki.modules.wiki.dto.EntrySummaryResponse;
import com.rfgz.mywiki.modules.wiki.dto.EntryUpdateRequest;
import com.rfgz.mywiki.modules.wiki.dto.EntryVersionResponse;
import com.rfgz.mywiki.modules.wiki.entity.Entry;
import com.rfgz.mywiki.modules.wiki.entity.EntryAuditLog;
import com.rfgz.mywiki.modules.wiki.entity.EntryLink;
import com.rfgz.mywiki.modules.wiki.entity.EntryVersion;
import com.rfgz.mywiki.modules.wiki.mapper.EntryAuditLogMapper;
import com.rfgz.mywiki.modules.wiki.mapper.EntryLinkMapper;
import com.rfgz.mywiki.modules.wiki.mapper.EntryMapper;
import com.rfgz.mywiki.modules.wiki.mapper.EntryVersionMapper;
import com.rfgz.mywiki.modules.wiki.service.EntryService;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

@Service
public class EntryServiceImpl extends ServiceImpl<EntryMapper, Entry> implements EntryService {

    private static final Pattern INTERNAL_LINK_PATTERN = Pattern.compile("\\[\\[([^\\[\\]]+)\\]\\]");

    private final EntryVersionMapper entryVersionMapper;
    private final EntryAuditLogMapper entryAuditLogMapper;
    private final EntryLinkMapper entryLinkMapper;

    /** 初始化词条服务所需的版本与审计依赖。 */
    public EntryServiceImpl(
        EntryVersionMapper entryVersionMapper,
        EntryAuditLogMapper entryAuditLogMapper,
        EntryLinkMapper entryLinkMapper
    ) {
        this.entryVersionMapper = entryVersionMapper;
        this.entryAuditLogMapper = entryAuditLogMapper;
        this.entryLinkMapper = entryLinkMapper;
    }

    @Override
    @Transactional
    /** 创建词条主记录并生成首个版本快照。 */
    public EntryDetailResponse createEntry(EntryCreateRequest request) {
        Entry existedEntry = lambdaQuery()
            .eq(Entry::getSlug, request.getSlug())
            .one();
        if (existedEntry != null) {
            throw new BizException("slug 已存在");
        }

        Long currentUserId = SecurityUtils.getCurrentUserId();
        LocalDateTime now = LocalDateTime.now();
        Entry entry = new Entry();
        entry.setTitle(request.getTitle());
        entry.setSlug(request.getSlug());
        entry.setStatus(resolveStatus(request.getStatus(), "DRAFT"));
        entry.setCreatorId(currentUserId);
        entry.setCreatedAt(now);
        entry.setUpdatedAt(now);
        save(entry);

        EntryVersion version = buildVersion(
            entry.getId(),
            1,
            request.getTitle(),
            request.getContentMarkdown(),
            request.getSummary(),
            currentUserId,
            false,
            null,
            buildDiffSummaryJson(null, request.getTitle(), request.getContentMarkdown()),
            now
        );
        entryVersionMapper.insert(version);

        entry.setCurrentVersionId(version.getId());
        updateById(entry);
        syncEntryLinks(entry, request.getContentMarkdown(), now);

        insertAuditLog(entry.getId(), version.getId(), "CREATE", currentUserId, request.getSummary(), now);
        return buildDetail(entry, version);
    }

    @Override
    @Transactional
    /** 基于模板批量创建一组新词条，并返回逐条处理结果。 */
    public EntryBatchCreateResponse batchCreateEntries(EntryBatchCreateRequest request) {
        EntryDetailResponse templateDetail = getEntryDetailBySlug(request.getTemplateSlug());
        List<EntryBatchCreateItemResponse> items = new ArrayList<>();
        int createdCount = 0;
        int skippedCount = 0;

        for (EntryBatchCreateItemRequest itemRequest : request.getItems()) {
            String title = normalizeTitle(itemRequest.getTitle());
            EntryBatchCreateItemResponse itemResponse = new EntryBatchCreateItemResponse();
            itemResponse.setTitle(title);

            if (!StringUtils.hasText(title)) {
                itemResponse.setResult("SKIPPED");
                itemResponse.setMessage("标题为空，已跳过");
                skippedCount++;
                items.add(itemResponse);
                continue;
            }

            if (existsActiveEntryByTitle(title)) {
                itemResponse.setResult("SKIPPED");
                itemResponse.setMessage("同名词条已存在，已跳过");
                skippedCount++;
                items.add(itemResponse);
                continue;
            }

            String requestedSlug = normalizeSlug(itemRequest.getSlug());
            String finalSlug = generateAvailableSlug(StringUtils.hasText(requestedSlug) ? requestedSlug : title);
            itemResponse.setSlug(finalSlug);

            EntryCreateRequest createRequest = new EntryCreateRequest();
            createRequest.setTitle(title);
            createRequest.setSlug(finalSlug);
            createRequest.setContentMarkdown(buildMarkdownFromTemplate(templateDetail.getContentMarkdown(), title));
            createRequest.setSummary(buildBatchSummary(itemRequest.getSummary(), templateDetail.getTitle()));
            createRequest.setStatus(resolveStatus(request.getStatus(), "DRAFT"));

            EntryDetailResponse createdEntry = createEntry(createRequest);
            itemResponse.setEntryId(createdEntry.getId());
            itemResponse.setResult("CREATED");
            itemResponse.setMessage("创建成功");
            createdCount++;
            items.add(itemResponse);
        }

        EntryBatchCreateResponse response = new EntryBatchCreateResponse();
        response.setTemplateSlug(request.getTemplateSlug());
        response.setTotalCount(items.size());
        response.setCreatedCount(createdCount);
        response.setSkippedCount(skippedCount);
        response.setItems(items);
        return response;
    }

    @Override
    @Transactional
    /** 基于当前词条内容生成下一个历史版本。 */
    public EntryDetailResponse updateEntry(Long entryId, EntryUpdateRequest request) {
        Entry entry = getEntryOrThrow(entryId);
        EntryVersion latestVersion = getCurrentVersion(entry);

        Long currentUserId = SecurityUtils.getCurrentUserId();
        LocalDateTime now = LocalDateTime.now();
        int nextVersionNo = latestVersion.getVersionNo() + 1;
        String finalTitle = StringUtils.hasText(request.getTitle()) ? request.getTitle() : entry.getTitle();

        EntryVersion newVersion = buildVersion(
            entryId,
            nextVersionNo,
            finalTitle,
            request.getContentMarkdown(),
            request.getSummary(),
            currentUserId,
            false,
            null,
            buildDiffSummaryJson(latestVersion, finalTitle, request.getContentMarkdown()),
            now
        );
        entryVersionMapper.insert(newVersion);

        entry.setTitle(finalTitle);
        entry.setStatus(resolveStatus(request.getStatus(), entry.getStatus()));
        entry.setCurrentVersionId(newVersion.getId());
        entry.setUpdatedAt(now);
        updateById(entry);
        syncEntryLinks(entry, request.getContentMarkdown(), now);

        insertAuditLog(entryId, newVersion.getId(), "UPDATE", currentUserId, request.getSummary(), now);
        return buildDetail(entry, newVersion);
    }

    @Override
    @Transactional
    /** 根据目标历史版本生成新的回滚版本。 */
    public EntryDetailResponse rollbackEntry(Long entryId, EntryRollbackRequest request) {
        Entry entry = getEntryOrThrow(entryId);
        EntryVersion currentVersion = getCurrentVersion(entry);
        EntryVersion targetVersion = getVersionOrThrow(entryId, request.getTargetVersionNo());

        Long currentUserId = SecurityUtils.getCurrentUserId();
        LocalDateTime now = LocalDateTime.now();
        int nextVersionNo = currentVersion.getVersionNo() + 1;
        String summary = StringUtils.hasText(request.getSummary())
            ? request.getSummary()
            : "回滚到版本 " + request.getTargetVersionNo();

        EntryVersion rollbackVersion = buildVersion(
            entryId,
            nextVersionNo,
            targetVersion.getTitleSnapshot(),
            targetVersion.getContentMarkdown(),
            summary,
            currentUserId,
            true,
            targetVersion.getId(),
            buildDiffSummaryJson(currentVersion, targetVersion.getTitleSnapshot(), targetVersion.getContentMarkdown()),
            now
        );
        entryVersionMapper.insert(rollbackVersion);

        entry.setTitle(targetVersion.getTitleSnapshot());
        entry.setStatus(resolveStatus(request.getStatus(), entry.getStatus()));
        entry.setCurrentVersionId(rollbackVersion.getId());
        entry.setUpdatedAt(now);
        updateById(entry);
        syncEntryLinks(entry, targetVersion.getContentMarkdown(), now);

        insertAuditLog(entryId, rollbackVersion.getId(), "ROLLBACK", currentUserId, summary, now);
        return buildDetail(entry, rollbackVersion);
    }

    @Override
    /** 读取词条当前生效版本的详情。 */
    public EntryDetailResponse getEntryDetail(Long entryId) {
        Entry entry = getEntryOrThrow(entryId);
        EntryVersion currentVersion = getCurrentVersion(entry);
        return buildDetail(entry, currentVersion);
    }

    @Override
    /** 通过 slug 读取词条详情。 */
    public EntryDetailResponse getEntryDetailBySlug(String slug) {
        Entry entry = lambdaQuery()
            .eq(Entry::getSlug, slug)
            .isNull(Entry::getDeletedAt)
            .one();
        if (entry == null) {
            throw new BizException("词条不存在");
        }
        EntryVersion currentVersion = getCurrentVersion(entry);
        return buildDetail(entry, currentVersion);
    }

    @Override
    /** 按版本号读取指定历史版本。 */
    public EntryDetailResponse getEntryVersionDetail(Long entryId, Integer versionNo) {
        Entry entry = getEntryOrThrow(entryId);
        EntryVersion version = getVersionOrThrow(entryId, versionNo);
        return buildDetail(entry, version);
    }

    @Override
    /** 对比两个版本之间的标题与正文差异。 */
    public EntryCompareResponse compareVersions(Long entryId, Integer fromVersionNo, Integer toVersionNo) {
        getEntryOrThrow(entryId);
        EntryVersion fromVersion = getVersionOrThrow(entryId, fromVersionNo);
        EntryVersion toVersion = getVersionOrThrow(entryId, toVersionNo);

        LineDiffSummary diffSummary = buildLineDiff(fromVersion.getContentMarkdown(), toVersion.getContentMarkdown());

        EntryCompareResponse response = new EntryCompareResponse();
        response.setEntryId(entryId);
        response.setFromVersion(fromVersionNo);
        response.setToVersion(toVersionNo);
        response.setFromTitle(fromVersion.getTitleSnapshot());
        response.setToTitle(toVersion.getTitleSnapshot());
        response.setTitleChanged(!fromVersion.getTitleSnapshot().equals(toVersion.getTitleSnapshot()));
        response.setAddedLines(diffSummary.addedLines());
        response.setRemovedLines(diffSummary.removedLines());
        response.setUnchangedLines(diffSummary.unchangedLines());
        response.setDiffLines(diffSummary.diffLines());
        return response;
    }

    @Override
    /** 为编辑页生成与详情页一致的正文预览 HTML。 */
    public EntryPreviewResponse renderPreview(EntryPreviewRequest request) {
        EntryPreviewResponse response = new EntryPreviewResponse();
        response.setContentHtml(renderHtml(request == null ? null : request.getContentMarkdown()));
        return response;
    }

    @Override
    /** 按关键字、状态和分页条件查询词条列表。 */
    public EntryListResponse listEntries(
        String keyword,
        String status,
        Boolean publishedOnly,
        String sortBy,
        String sortOrder,
        Integer page,
        Integer pageSize
    ) {
        int safePage = normalizePage(page);
        int safePageSize = normalizePageSize(pageSize);
        long total = count(buildEntryListQuery(keyword, status, publishedOnly));
        int offset = (safePage - 1) * safePageSize;

        LambdaQueryWrapper<Entry> queryWrapper = buildEntryListQuery(keyword, status, publishedOnly);
        applySorting(queryWrapper, sortBy, sortOrder);

        List<EntrySummaryResponse> items = list(queryWrapper
            .last("limit " + safePageSize + " offset " + offset)
        ).stream()
            .map(this::buildSummary)
            .filter(Objects::nonNull)
            .toList();

        EntryListResponse response = new EntryListResponse();
        response.setItems(items);
        response.setTotal(total);
        response.setPage(safePage);
        response.setPageSize(safePageSize);
        response.setTotalPages(total == 0 ? 0 : (total + safePageSize - 1) / safePageSize);
        response.setHasNext((long) safePage * safePageSize < total);
        return response;
    }

    @Override
    /** 按版本号倒序返回词条历史版本列表。 */
    public List<EntryVersionResponse> listVersions(Long entryId) {
        getEntryOrThrow(entryId);
        return entryVersionMapper.selectList(
            new LambdaQueryWrapper<EntryVersion>()
                .eq(EntryVersion::getEntryId, entryId)
                .orderByDesc(EntryVersion::getVersionNo)
        ).stream().map(this::buildVersionResponse).toList();
    }

    /** 校验词条存在且未被删除。 */
    private Entry getEntryOrThrow(Long entryId) {
        Entry entry = getById(entryId);
        if (entry == null || entry.getDeletedAt() != null) {
            throw new BizException("词条不存在");
        }
        return entry;
    }

    /** 按版本号查找词条的历史版本。 */
    private EntryVersion getVersionOrThrow(Long entryId, Integer versionNo) {
        EntryVersion version = entryVersionMapper.selectOne(
            new LambdaQueryWrapper<EntryVersion>()
                .eq(EntryVersion::getEntryId, entryId)
                .eq(EntryVersion::getVersionNo, versionNo)
        );
        if (version == null) {
            throw new BizException("指定版本不存在");
        }
        return version;
    }

    /** 获取词条当前版本，没有指针时回退到最新版本。 */
    private EntryVersion getCurrentVersion(Entry entry) {
        EntryVersion version = entry.getCurrentVersionId() == null
            ? null
            : entryVersionMapper.selectById(entry.getCurrentVersionId());
        if (version != null) {
            return version;
        }
        EntryVersion latestVersion = getLatestVersion(entry.getId());
        if (latestVersion == null) {
            throw new BizException("词条没有可用版本");
        }
        return latestVersion;
    }

    /** 查询版本号最大的那条版本记录。 */
    private EntryVersion getLatestVersion(Long entryId) {
        return entryVersionMapper.selectOne(
            new LambdaQueryWrapper<EntryVersion>()
                .eq(EntryVersion::getEntryId, entryId)
                .orderByDesc(EntryVersion::getVersionNo)
                .last("limit 1")
        );
    }

    /** 构造待落库的版本实体。 */
    private EntryVersion buildVersion(
        Long entryId,
        Integer versionNo,
        String title,
        String contentMarkdown,
        String summary,
        Long editorId,
        boolean isRollback,
        Long sourceVersionId,
        Map<String, Object> diffJson,
        LocalDateTime now
    ) {
        EntryVersion version = new EntryVersion();
        version.setEntryId(entryId);
        version.setVersionNo(versionNo);
        version.setTitleSnapshot(title);
        version.setContentMarkdown(contentMarkdown);
        version.setContentHtml(renderHtml(contentMarkdown));
        version.setSummary(summary);
        version.setDiffJson(diffJson);
        version.setEditorId(editorId);
        version.setIsRollback(isRollback);
        version.setSourceVersionId(sourceVersionId);
        version.setCreatedAt(now);
        return version;
    }

    /** 组合词条主表与版本表数据生成详情响应。 */
    private EntryDetailResponse buildDetail(Entry entry, EntryVersion version) {
        EntryDetailResponse response = new EntryDetailResponse();
        response.setId(entry.getId());
        response.setTitle(version.getTitleSnapshot());
        response.setSlug(entry.getSlug());
        response.setStatus(entry.getStatus());
        response.setCurrentVersion(version.getVersionNo());
        response.setContentMarkdown(version.getContentMarkdown());
        response.setContentHtml(version.getContentHtml());
        response.setSummary(version.getSummary());
        response.setCreatorId(entry.getCreatorId());
        response.setEditorId(version.getEditorId());
        response.setReferencedBy(findReferencedByEntries(entry.getId()));
        response.setCreatedAt(entry.getCreatedAt());
        response.setUpdatedAt(entry.getUpdatedAt());
        return response;
    }

    /** 将版本实体转换为列表使用的摘要结构。 */
    private EntryVersionResponse buildVersionResponse(EntryVersion version) {
        EntryVersionResponse response = new EntryVersionResponse();
        response.setId(version.getId());
        response.setEntryId(version.getEntryId());
        response.setVersionNo(version.getVersionNo());
        response.setTitleSnapshot(version.getTitleSnapshot());
        response.setSummary(version.getSummary());
        response.setEditorId(version.getEditorId());
        response.setIsRollback(version.getIsRollback());
        response.setSourceVersionId(version.getSourceVersionId());
        response.setCreatedAt(version.getCreatedAt());
        return response;
    }

    /** 将词条实体转换为搜索页摘要对象。 */
    private EntrySummaryResponse buildSummary(Entry entry) {
        EntryVersion version = getCurrentVersion(entry);
        EntrySummaryResponse response = new EntrySummaryResponse();
        response.setId(entry.getId());
        response.setTitle(entry.getTitle());
        response.setSlug(entry.getSlug());
        response.setStatus(entry.getStatus());
        response.setCurrentVersion(version.getVersionNo());
        response.setSummary(version.getSummary());
        response.setUpdatedAt(entry.getUpdatedAt());
        return response;
    }

    /** 同步当前词条正文里的内部链接关系。 */
    private void syncEntryLinks(Entry entry, String markdown, LocalDateTime now) {
        entryLinkMapper.delete(new LambdaQueryWrapper<EntryLink>().eq(EntryLink::getEntryId, entry.getId()));
        unlinkStaleReferences(entry);

        Set<String> titles = extractInternalLinkTitles(markdown);
        if (titles.isEmpty()) {
            rebindReferencesByTitle(entry.getTitle(), entry.getId());
            return;
        }

        Map<String, Long> linkedEntryIdsByTitle = resolveLinkedEntryIds(titles);
        for (String title : titles) {
            EntryLink link = new EntryLink();
            link.setEntryId(entry.getId());
            link.setLinkedEntryTitle(title);
            link.setLinkedEntryId(linkedEntryIdsByTitle.get(title));
            link.setCreatedAt(now);
            entryLinkMapper.insert(link);
        }

        rebindReferencesByTitle(entry.getTitle(), entry.getId());
    }

    /** 查询当前词条被哪些其他词条引用。 */
    private List<EntrySummaryResponse> findReferencedByEntries(Long entryId) {
        List<EntryLink> inboundLinks = entryLinkMapper.selectList(
            new LambdaQueryWrapper<EntryLink>().eq(EntryLink::getLinkedEntryId, entryId)
        );
        if (inboundLinks.isEmpty()) {
            return List.of();
        }

        List<Long> sourceEntryIds = inboundLinks.stream()
            .map(EntryLink::getEntryId)
            .distinct()
            .toList();

        return lambdaQuery()
            .in(Entry::getId, sourceEntryIds)
            .isNull(Entry::getDeletedAt)
            .orderByDesc(Entry::getUpdatedAt)
            .list()
            .stream()
            .map(this::buildSummary)
            .filter(Objects::nonNull)
            .toList();
    }

    /** 解析标题集合当前可关联到的词条 ID。 */
    private Map<String, Long> resolveLinkedEntryIds(Set<String> titles) {
        if (titles.isEmpty()) {
            return Map.of();
        }

        List<Entry> matchedEntries = lambdaQuery()
            .in(Entry::getTitle, titles)
            .isNull(Entry::getDeletedAt)
            .orderByDesc(Entry::getUpdatedAt)
            .list();

        Map<String, Long> linkedEntryIdsByTitle = new LinkedHashMap<>();
        for (Entry matchedEntry : matchedEntries) {
            String title = matchedEntry.getTitle();
            if (!linkedEntryIdsByTitle.containsKey(title) || "PUBLISHED".equals(matchedEntry.getStatus())) {
                linkedEntryIdsByTitle.put(title, matchedEntry.getId());
            }
        }
        return linkedEntryIdsByTitle;
    }

    /** 将标题已匹配的新词条回填到历史引用记录中。 */
    private void rebindReferencesByTitle(String title, Long entryId) {
        if (!StringUtils.hasText(title) || entryId == null) {
            return;
        }

        List<EntryLink> links = entryLinkMapper.selectList(
            new LambdaQueryWrapper<EntryLink>().eq(EntryLink::getLinkedEntryTitle, title)
        );
        for (EntryLink link : links) {
            if (!entryId.equals(link.getLinkedEntryId())) {
                link.setLinkedEntryId(entryId);
                entryLinkMapper.updateById(link);
            }
        }
    }

    /** 当词条标题变化时，解除旧标题留下的失效引用。 */
    private void unlinkStaleReferences(Entry entry) {
        if (entry == null || entry.getId() == null) {
            return;
        }

        List<EntryLink> staleLinks = entryLinkMapper.selectList(
            new LambdaQueryWrapper<EntryLink>()
                .eq(EntryLink::getLinkedEntryId, entry.getId())
                .ne(StringUtils.hasText(entry.getTitle()), EntryLink::getLinkedEntryTitle, entry.getTitle())
        );
        for (EntryLink staleLink : staleLinks) {
            staleLink.setLinkedEntryId(null);
            entryLinkMapper.updateById(staleLink);
        }
    }

    /** 写入词条操作审计日志。 */
    private void insertAuditLog(Long entryId, Long versionId, String action, Long operatorId, String remark, LocalDateTime now) {
        EntryAuditLog auditLog = new EntryAuditLog();
        auditLog.setEntryId(entryId);
        auditLog.setVersionId(versionId);
        auditLog.setAction(action);
        auditLog.setOperatorId(operatorId);
        auditLog.setRemark(remark);
        auditLog.setCreatedAt(now);
        entryAuditLogMapper.insert(auditLog);
    }

    /** 生成当前版本相对于上一版本的差异摘要。 */
    private Map<String, Object> buildDiffSummaryJson(EntryVersion previousVersion, String currentTitle, String currentContent) {
        String previousTitle = previousVersion == null ? "" : previousVersion.getTitleSnapshot();
        String previousContent = previousVersion == null ? "" : previousVersion.getContentMarkdown();
        LineDiffSummary diffSummary = buildLineDiff(previousContent, currentContent);
        boolean titleChanged = !previousTitle.equals(currentTitle);
        Map<String, Object> diffSummaryJson = new LinkedHashMap<>();
        diffSummaryJson.put("titleChanged", titleChanged);
        diffSummaryJson.put("addedLines", diffSummary.addedLines());
        diffSummaryJson.put("removedLines", diffSummary.removedLines());
        diffSummaryJson.put("unchangedLines", diffSummary.unchangedLines());
        return diffSummaryJson;
    }

    /** 基于 LCS 算法按行计算正文差异。 */
    private LineDiffSummary buildLineDiff(String fromContent, String toContent) {
        String[] fromLines = splitLines(fromContent);
        String[] toLines = splitLines(toContent);
        int[][] lcs = buildLcsMatrix(fromLines, toLines);

        List<EntryDiffLineResponse> diffLines = new ArrayList<>();
        int i = 0;
        int j = 0;
        int added = 0;
        int removed = 0;
        int unchanged = 0;
        int fromLineNo = 1;
        int toLineNo = 1;

        while (i < fromLines.length && j < toLines.length) {
            if (fromLines[i].equals(toLines[j])) {
                diffLines.add(buildDiffLine("UNCHANGED", fromLineNo, toLineNo, fromLines[i]));
                unchanged++;
                i++;
                j++;
                fromLineNo++;
                toLineNo++;
            } else if (lcs[i + 1][j] >= lcs[i][j + 1]) {
                diffLines.add(buildDiffLine("REMOVED", fromLineNo, null, fromLines[i]));
                removed++;
                i++;
                fromLineNo++;
            } else {
                diffLines.add(buildDiffLine("ADDED", null, toLineNo, toLines[j]));
                added++;
                j++;
                toLineNo++;
            }
        }

        while (i < fromLines.length) {
            diffLines.add(buildDiffLine("REMOVED", fromLineNo, null, fromLines[i]));
            removed++;
            i++;
            fromLineNo++;
        }

        while (j < toLines.length) {
            diffLines.add(buildDiffLine("ADDED", null, toLineNo, toLines[j]));
            added++;
            j++;
            toLineNo++;
        }

        return new LineDiffSummary(added, removed, unchanged, diffLines);
    }

    /** 构建 diff 过程所需的最长公共子序列矩阵。 */
    private int[][] buildLcsMatrix(String[] fromLines, String[] toLines) {
        int[][] lcs = new int[fromLines.length + 1][toLines.length + 1];
        for (int i = fromLines.length - 1; i >= 0; i--) {
            for (int j = toLines.length - 1; j >= 0; j--) {
                if (fromLines[i].equals(toLines[j])) {
                    lcs[i][j] = lcs[i + 1][j + 1] + 1;
                } else {
                    lcs[i][j] = Math.max(lcs[i + 1][j], lcs[i][j + 1]);
                }
            }
        }
        return lcs;
    }

    /** 生成单行差异响应对象。 */
    private EntryDiffLineResponse buildDiffLine(String type, Integer fromLineNo, Integer toLineNo, String content) {
        EntryDiffLineResponse response = new EntryDiffLineResponse();
        response.setType(type);
        response.setFromLineNo(fromLineNo);
        response.setToLineNo(toLineNo);
        response.setContent(content);
        return response;
    }

    /** 将正文拆分为可比较的行数组。 */
    private String[] splitLines(String content) {
        if (!StringUtils.hasText(content)) {
            return new String[0];
        }
        return content.split("\\R", -1);
    }

    /** 为词条状态字段兜底默认值。 */
    private String resolveStatus(String requestStatus, String defaultStatus) {
        return StringUtils.hasText(requestStatus) ? requestStatus : defaultStatus;
    }

    /** 统一整理批量创建场景传入的标题文本。 */
    private String normalizeTitle(String title) {
        return title == null ? "" : title.trim();
    }

    /** 统一整理批量创建场景传入的 slug 文本。 */
    private String normalizeSlug(String slug) {
        if (!StringUtils.hasText(slug)) {
            return "";
        }
        return slug.trim().toLowerCase()
            .replace("/", "-")
            .replace("\\", "-")
            .replace(" ", "-");
    }

    /** 判断当前系统中是否已经存在同名且未删除的词条。 */
    private boolean existsActiveEntryByTitle(String title) {
        return lambdaQuery()
            .eq(Entry::getTitle, title)
            .isNull(Entry::getDeletedAt)
            .count() > 0;
    }

    /** 为批量创建场景生成可落库的唯一 slug。 */
    private String generateAvailableSlug(String source) {
        String normalized = normalizeSlug(source);
        String baseSlug = StringUtils.hasText(normalized) ? normalized : "entry";
        String candidate = baseSlug;
        int suffix = 2;

        while (lambdaQuery().eq(Entry::getSlug, candidate).count() > 0) {
            candidate = baseSlug + "-" + suffix;
            suffix++;
        }
        return candidate;
    }

    /** 用模板正文生成新词条正文，并将首个一级标题替换成目标词条标题。 */
    private String buildMarkdownFromTemplate(String templateMarkdown, String title) {
        if (!StringUtils.hasText(templateMarkdown)) {
            return "# " + title + System.lineSeparator();
        }

        String[] lines = templateMarkdown.split("\\R", -1);
        for (int i = 0; i < lines.length; i++) {
            if (lines[i].startsWith("# ")) {
                lines[i] = "# " + title;
                return String.join(System.lineSeparator(), lines);
            }
        }
        return "# " + title + System.lineSeparator() + System.lineSeparator() + templateMarkdown;
    }

    /** 为批量创建生成默认的创建说明文案。 */
    private String buildBatchSummary(String summary, String templateTitle) {
        if (StringUtils.hasText(summary)) {
            return summary.trim();
        }
        return "基于模板《" + templateTitle + "》批量创建";
    }

    /** 组装搜索列表的基础查询条件。 */
    private LambdaQueryWrapper<Entry> buildEntryListQuery(String keyword, String status, Boolean publishedOnly) {
        LambdaQueryWrapper<Entry> queryWrapper = new LambdaQueryWrapper<Entry>()
            .isNull(Entry::getDeletedAt);

        if (Boolean.TRUE.equals(publishedOnly)) {
            queryWrapper.eq(Entry::getStatus, "PUBLISHED");
        } else if (StringUtils.hasText(status)) {
            queryWrapper.eq(Entry::getStatus, status);
        }

        if (StringUtils.hasText(keyword)) {
            queryWrapper.and(wrapper -> wrapper
                .like(Entry::getTitle, keyword)
                .or()
                .like(Entry::getSlug, keyword)
            );
        }

        return queryWrapper;
    }

    /** 规范化分页页码，避免非法页数。 */
    private int normalizePage(Integer page) {
        if (page == null || page < 1) {
            return 1;
        }
        return page;
    }

    /** 规范化每页条数并限制最大返回量。 */
    private int normalizePageSize(Integer pageSize) {
        if (pageSize == null || pageSize < 1) {
            return 8;
        }
        return Math.min(pageSize, 20);
    }

    /** 根据排序字段与顺序为查询追加排序规则。 */
    private void applySorting(LambdaQueryWrapper<Entry> queryWrapper, String sortBy, String sortOrder) {
        boolean ascending = "asc".equalsIgnoreCase(sortOrder);
        String normalizedSortBy = StringUtils.hasText(sortBy) ? sortBy : "updatedAt";

        if ("title".equals(normalizedSortBy)) {
            queryWrapper.orderBy(true, ascending, Entry::getTitle);
            return;
        }
        if ("status".equals(normalizedSortBy)) {
            queryWrapper.orderBy(true, ascending, Entry::getStatus)
                .orderByDesc(Entry::getUpdatedAt);
            return;
        }
        if ("createdAt".equals(normalizedSortBy)) {
            queryWrapper.orderBy(true, ascending, Entry::getCreatedAt);
            return;
        }
        queryWrapper.orderBy(true, ascending, Entry::getUpdatedAt);
    }

    /** 将 markdown 简单渲染为 HTML 预览内容。 */
    private String renderHtml(String markdown) {
        if (!StringUtils.hasText(markdown)) {
            return "";
        }
        Map<String, String> internalLinkTargets = resolveInternalLinkTargets(markdown);
        Matcher matcher = INTERNAL_LINK_PATTERN.matcher(markdown);
        StringBuilder html = new StringBuilder("<pre class=\"wiki-rendered\">");
        int lastIndex = 0;

        while (matcher.find()) {
            html.append(escapeHtml(markdown.substring(lastIndex, matcher.start())));
            String rawTitle = matcher.group(1);
            String linkTitle = rawTitle == null ? "" : rawTitle.trim();
            html.append(buildInternalLinkHtml(linkTitle, internalLinkTargets.get(linkTitle)));
            lastIndex = matcher.end();
        }

        html.append(escapeHtml(markdown.substring(lastIndex)));
        html.append("</pre>");
        return html.toString();
    }

    /** 对字符串执行基础 HTML 转义。 */
    private String escapeHtml(String text) {
        return text
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;");
    }

    /** 批量解析正文中的内部链接目标词条。 */
    private Map<String, String> resolveInternalLinkTargets(String markdown) {
        Set<String> titles = extractInternalLinkTitles(markdown);
        if (titles.isEmpty()) {
            return Map.of();
        }

        List<Entry> matchedEntries = lambdaQuery()
            .in(Entry::getTitle, titles)
            .isNull(Entry::getDeletedAt)
            .orderByDesc(Entry::getUpdatedAt)
            .list();

        Map<String, String> targets = new LinkedHashMap<>();
        for (Entry matchedEntry : matchedEntries) {
            String title = matchedEntry.getTitle();
            if (!targets.containsKey(title) || "PUBLISHED".equals(matchedEntry.getStatus())) {
                targets.put(title, matchedEntry.getSlug());
            }
        }
        return targets;
    }

    /** 提取正文里出现过的内部链接标题。 */
    private Set<String> extractInternalLinkTitles(String markdown) {
        Matcher matcher = INTERNAL_LINK_PATTERN.matcher(markdown);
        Set<String> titles = new LinkedHashSet<>();
        while (matcher.find()) {
            String title = matcher.group(1);
            if (title != null && StringUtils.hasText(title.trim())) {
                titles.add(title.trim());
            }
        }
        return titles;
    }

    /** 将内部链接渲染成词条详情或带标题预填的新建入口。 */
    private String buildInternalLinkHtml(String title, String slug) {
        String safeTitle = escapeHtml(title);
        if (!StringUtils.hasText(title)) {
            return "[[]]";
        }

        if (StringUtils.hasText(slug)) {
            return "<a class=\"wiki-link\" href=\"/entries/" + urlEncode(slug) + "\" data-router-link=\"true\">"
                + safeTitle
                + "</a>";
        }

        return "<a class=\"wiki-link wiki-link-missing\" href=\"/entries/new?title=" + urlEncode(title) + "\" data-router-link=\"true\">"
            + safeTitle
            + "</a>";
    }

    /** 对内部链接参数做 URL 编码。 */
    private String urlEncode(String value) {
        return URLEncoder.encode(value, StandardCharsets.UTF_8);
    }

    private static final class LineDiffSummary {

        private final int addedLines;
        private final int removedLines;
        private final int unchangedLines;
        private final List<EntryDiffLineResponse> diffLines;

        private LineDiffSummary(
            int addedLines,
            int removedLines,
            int unchangedLines,
            List<EntryDiffLineResponse> diffLines
        ) {
            this.addedLines = addedLines;
            this.removedLines = removedLines;
            this.unchangedLines = unchangedLines;
            this.diffLines = Collections.unmodifiableList(diffLines);
        }

        public int addedLines() {
            return addedLines;
        }

        public int removedLines() {
            return removedLines;
        }

        public int unchangedLines() {
            return unchangedLines;
        }

        public List<EntryDiffLineResponse> diffLines() {
            return diffLines;
        }
    }
}
