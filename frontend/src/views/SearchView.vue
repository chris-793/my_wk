<template>
  <section class="page-stack">
    <article class="paper-card search-hero">
      <p class="eyebrow">词条搜索</p>
      <div class="search-head">
        <div>
          <h1>搜索知识库</h1>
          <p class="muted">按标题、slug 或分类快速定位你要维护的词条。</p>
        </div>
        <RouterLink class="ghost-button" to="/">返回首页</RouterLink>
      </div>

      <form class="hero-search" @submit.prevent="submitSearch">
        <input
          v-model.trim="keyword"
          class="field hero-search-input"
          placeholder="输入关键词，例如：Spring、维基、动物迷城"
        />
        <button class="primary-button" type="submit" :disabled="loading">
          {{ loading ? '搜索中...' : '开始搜索' }}
        </button>
      </form>

      <div class="hero-actions">
        <RouterLink class="ghost-button" to="/categories">查看分类总览</RouterLink>
      </div>

      <div class="search-filter-row">
        <label class="filter-field">
          <span>分类筛选</span>
          <input
            v-model.trim="category"
            list="wiki-category-options"
            class="field field-compact"
            placeholder="例如：角色、任务、地图"
          />
          <datalist id="wiki-category-options">
            <option v-for="item in categoryOptions" :key="item.slug" :value="item.name">
              {{ item.name }}
            </option>
          </datalist>
        </label>

        <label class="filter-field">
          <span>状态筛选</span>
          <select v-model="status" class="field field-compact">
            <option value="">全部状态</option>
            <option value="PUBLISHED">已发布</option>
            <option value="DRAFT">草稿</option>
            <option value="PENDING_REVIEW">待审核</option>
            <option value="ARCHIVED">已归档</option>
          </select>
        </label>

        <label class="filter-field">
          <span>排序方式</span>
          <select v-model="sortKey" class="field field-compact">
            <option value="updatedAt:desc">最近更新</option>
            <option value="createdAt:desc">最新创建</option>
            <option value="title:asc">标题 A-Z</option>
            <option value="title:desc">标题 Z-A</option>
            <option value="status:asc">状态升序</option>
          </select>
        </label>

        <label class="filter-field">
          <span>每页条数</span>
          <select v-model="pageSize" class="field field-compact">
            <option :value="10">10 条</option>
            <option :value="12">12 条</option>
            <option :value="20">20 条</option>
          </select>
        </label>

        <label class="checkbox-pill">
          <input v-model="publishedOnly" type="checkbox" />
          <span>只看已发布词条</span>
        </label>
      </div>

      <div v-if="topCategories.length" class="search-chips">
        <button
          v-for="item in topCategories"
          :key="item.slug"
          class="chip-button"
          type="button"
          @click="applyCategory(item.name)"
        >
          {{ item.name }} · {{ item.entryCount }}
        </button>
      </div>

      <div v-if="recentKeywords.length" class="search-chips">
        <button
          v-for="item in recentKeywords"
          :key="item"
          class="chip-button"
          type="button"
          @click="applyRecentKeyword(item)"
        >
          {{ item }}
        </button>
      </div>
    </article>

    <article class="paper-card">
      <div class="panel-heading">
        <div>
          <h2>{{ hasActiveFilters ? '搜索结果' : '全部词条' }}</h2>
          <p class="muted">{{ resultDescription }}</p>
        </div>
        <span class="results-badge">{{ total }} 条</span>
      </div>

      <div v-if="hasActiveFilters || total > 0" class="filter-bar">
        <span v-if="activeKeyword" class="filter-pill">关键词：{{ activeKeyword }}</span>
        <span v-if="activeCategory" class="filter-pill">分类：{{ activeCategory }}</span>
        <span v-if="activeStatus" class="filter-pill">状态：{{ formatStatus(activeStatus) }}</span>
        <span class="filter-pill">排序：{{ sortLabel }}</span>
        <span class="filter-pill filter-pill-soft">每页：{{ activePageSize }} 条</span>
        <span v-if="activePublishedOnly" class="filter-pill">范围：仅已发布</span>
        <span class="filter-pill filter-pill-soft">页码：第 {{ currentPage }} / {{ totalPages || 1 }} 页</span>
        <button v-if="hasActiveFilters" class="ghost-button filter-clear" type="button" @click="clearSearch">
          清空筛选
        </button>
      </div>

      <div v-if="loading" class="loading-card">
        <EmptyStatePanel
          icon="..."
          title="正在搜索"
          description="正在匹配标题、slug 与分类，请稍候。"
        />
      </div>
      <p v-else-if="errorMessage" class="error-text">{{ errorMessage }}</p>
      <EmptyStatePanel
        v-else-if="items.length === 0 && hasActiveFilters"
        icon="??"
        title="没有找到匹配词条"
        :description="emptyDescription"
      />
      <EmptyStatePanel
        v-else-if="items.length === 0"
        icon="::"
        title="暂无可浏览内容"
        description="知识库里还没有可展示的词条，先创建一篇内容吧。"
      />
      <EntrySummaryList v-else :items="items" :keyword="activeKeyword" />

      <div v-if="totalPages > 1" class="pagination-bar">
        <button class="ghost-button" type="button" :disabled="currentPage <= 1" @click="changePage(currentPage - 1)">
          上一页
        </button>
        <span class="pagination-text">
          第 {{ currentPage }} / {{ totalPages }} 页，共 {{ total }} 条结果
        </span>
        <button class="ghost-button" type="button" :disabled="currentPage >= totalPages" @click="changePage(currentPage + 1)">
          下一页
        </button>
      </div>
    </article>
  </section>
</template>

<script setup>
import { computed, onMounted, ref, watch } from 'vue'
import { RouterLink, useRoute, useRouter } from 'vue-router'
import EmptyStatePanel from '../components/EmptyStatePanel.vue'
import EntrySummaryList from '../components/EntrySummaryList.vue'
import { entryApi } from '../api/entries'
import { loadRecentSearches, saveRecentSearch } from '../utils/searchHistory'

const route = useRoute()
const router = useRouter()

const keyword = ref('')
const category = ref('')
const status = ref('')
const publishedOnly = ref(false)
const sortKey = ref('updatedAt:desc')
const pageSize = ref(12)
const loading = ref(false)
const errorMessage = ref('')
const listData = ref({ items: [], total: 0, page: 1, pageSize: 12, totalPages: 0, hasNext: false })
const recentKeywords = ref([])
const categoryOptions = ref([])

const activeKeyword = computed(() => route.query.keyword?.toString().trim() || '')
const activeCategory = computed(() => route.query.category?.toString().trim() || '')
const activeStatus = computed(() => route.query.status?.toString().trim() || '')
const activePublishedOnly = computed(() => route.query.publishedOnly === 'true')
const activeSortBy = computed(() => route.query.sortBy?.toString().trim() || 'updatedAt')
const activeSortOrder = computed(() => route.query.sortOrder?.toString().trim() || 'desc')
const activePageSize = computed(() => {
  const parsed = Number.parseInt(route.query.pageSize?.toString() || '12', 10)
  return Number.isNaN(parsed) || parsed < 1 ? 12 : parsed
})
const currentPage = computed(() => {
  const parsed = Number.parseInt(route.query.page?.toString() || '1', 10)
  return Number.isNaN(parsed) || parsed < 1 ? 1 : parsed
})
const items = computed(() => listData.value.items || [])
const total = computed(() => listData.value.total || 0)
const totalPages = computed(() => listData.value.totalPages || 0)
const topCategories = computed(() => categoryOptions.value.slice(0, 8))
const hasActiveFilters = computed(() => Boolean(
  activeKeyword.value
  || activeCategory.value
  || activeStatus.value
  || activePublishedOnly.value
  || activeSortBy.value !== 'updatedAt'
  || activeSortOrder.value !== 'desc'
  || activePageSize.value !== 12
))

const statusLabels = {
  DRAFT: '草稿',
  PUBLISHED: '已发布',
  PENDING_REVIEW: '待审核',
  ARCHIVED: '已归档'
}

const sortLabels = {
  'updatedAt:desc': '最近更新',
  'createdAt:desc': '最新创建',
  'title:asc': '标题 A-Z',
  'title:desc': '标题 Z-A',
  'status:asc': '状态升序'
}

const sortLabel = computed(() => sortLabels[`${activeSortBy.value}:${activeSortOrder.value}`] || '最近更新')

const resultDescription = computed(() => {
  if (hasActiveFilters.value) {
    return `当前条件下共找到 ${total.value} 条结果，正在展示第 ${currentPage.value} 页。`
  }
  return '当前未输入关键词，展示最近可浏览的词条。'
})

const emptyDescription = computed(() => {
  if (activeKeyword.value) {
    return `没有找到与“${activeKeyword.value}”相关的词条，可以换个关键词再试试。`
  }
  if (activeCategory.value) {
    return `当前没有命中分类“${activeCategory.value}”的词条。`
  }
  if (activeStatus.value || activePublishedOnly.value) {
    return '当前筛选条件下没有匹配词条，可以放宽条件后再试。'
  }
  return '当前没有匹配结果。'
})

function formatStatus(statusValue) {
  return statusLabels[statusValue] || statusValue
}

function parseSortKey(value) {
  const [sortBy, sortOrder] = value.split(':')
  return { sortBy, sortOrder }
}

async function loadEntries() {
  loading.value = true
  errorMessage.value = ''

  try {
    listData.value = await entryApi.list({
      keyword: activeKeyword.value,
      category: activeCategory.value,
      status: activeStatus.value,
      publishedOnly: activePublishedOnly.value,
      sortBy: activeSortBy.value,
      sortOrder: activeSortOrder.value,
      page: currentPage.value,
      pageSize: activePageSize.value
    })
  } catch (error) {
    errorMessage.value = error.message
  } finally {
    loading.value = false
  }
}

async function loadCategories() {
  try {
    categoryOptions.value = await entryApi.listCategories({ limit: 30 })
  } catch {
    categoryOptions.value = []
  }
}

function submitSearch() {
  if (keyword.value) {
    recentKeywords.value = saveRecentSearch(keyword.value)
  }

  const { sortBy, sortOrder } = parseSortKey(sortKey.value)
  router.push({
    name: 'search',
    query: buildQuery({
      keyword: keyword.value,
      category: category.value,
      status: status.value,
      publishedOnly: publishedOnly.value ? 'true' : '',
      sortBy,
      sortOrder,
      page: '1',
      pageSize: String(pageSize.value)
    })
  })
}

function applyRecentKeyword(value) {
  keyword.value = value
  submitSearch()
}

function applyCategory(value) {
  category.value = value
  submitSearch()
}

function clearSearch() {
  keyword.value = ''
  category.value = ''
  status.value = ''
  publishedOnly.value = false
  sortKey.value = 'updatedAt:desc'
  pageSize.value = 12
  router.push({ name: 'search' })
}

function changePage(page) {
  router.push({
    name: 'search',
    query: buildQuery({
      keyword: activeKeyword.value,
      category: activeCategory.value,
      status: activeStatus.value,
      publishedOnly: activePublishedOnly.value ? 'true' : '',
      sortBy: activeSortBy.value,
      sortOrder: activeSortOrder.value,
      page: String(page),
      pageSize: String(activePageSize.value)
    })
  })
}

function buildQuery(params) {
  return Object.fromEntries(
    Object.entries(params).filter(([, value]) => value !== undefined && value !== null && value !== '')
  )
}

watch(
  () => [
    route.query.keyword,
    route.query.category,
    route.query.status,
    route.query.publishedOnly,
    route.query.sortBy,
    route.query.sortOrder,
    route.query.page,
    route.query.pageSize
  ],
  () => {
    keyword.value = activeKeyword.value
    category.value = activeCategory.value
    status.value = activeStatus.value
    publishedOnly.value = activePublishedOnly.value
    sortKey.value = `${activeSortBy.value}:${activeSortOrder.value}`
    pageSize.value = activePageSize.value
    loadEntries()
  }
)

onMounted(() => {
  recentKeywords.value = loadRecentSearches()
  keyword.value = activeKeyword.value
  category.value = activeCategory.value
  status.value = activeStatus.value
  publishedOnly.value = activePublishedOnly.value
  sortKey.value = `${activeSortBy.value}:${activeSortOrder.value}`
  pageSize.value = activePageSize.value
  loadCategories()
  loadEntries()
})
</script>
