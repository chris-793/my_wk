<template>
  <section class="page-stack">
    <article v-if="detail" class="paper-card search-hero">
      <p class="eyebrow">分类详情</p>
      <div class="search-head">
        <div>
          <h1>{{ detail.name }}</h1>
          <p class="muted">该分类当前收录 {{ detail.entryCount }} 篇词条。</p>
        </div>
        <div class="hero-actions">
          <RouterLink class="ghost-button" to="/categories">全部分类</RouterLink>
          <RouterLink class="ghost-button" :to="{ name: 'search', query: { category: detail.name, page: '1' } }">
            在搜索页查看
          </RouterLink>
        </div>
      </div>

      <div class="search-filter-row">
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

      <div class="hero-actions">
        <button class="primary-button" type="button" @click="applyFilters">应用筛选</button>
      </div>
    </article>

    <article class="paper-card">
      <div class="panel-heading">
        <div>
          <h2>分类词条</h2>
          <p class="muted">{{ detail ? `正在查看第 ${currentPage} / ${detail.totalPages || 1} 页` : '加载分类数据中' }}</p>
        </div>
        <span class="results-badge">{{ detail?.entryCount || 0 }} 条</span>
      </div>

      <div v-if="loading" class="loading-card">
        <p>正在加载分类词条...</p>
      </div>
      <p v-else-if="errorMessage" class="error-text">{{ errorMessage }}</p>
      <EntrySummaryList v-else-if="detail?.items?.length" :items="detail.items" />
      <div v-else class="directory-empty">
        <p class="muted">当前筛选条件下没有词条。</p>
      </div>

      <div v-if="detail && detail.totalPages > 1" class="pagination-bar">
        <button class="ghost-button" type="button" :disabled="currentPage <= 1" @click="changePage(currentPage - 1)">
          上一页
        </button>
        <span class="pagination-text">
          第 {{ currentPage }} / {{ detail.totalPages }} 页，共 {{ detail.entryCount }} 条结果
        </span>
        <button class="ghost-button" type="button" :disabled="currentPage >= detail.totalPages" @click="changePage(currentPage + 1)">
          下一页
        </button>
      </div>
    </article>
  </section>
</template>

<script setup>
import { computed, onMounted, ref, watch } from 'vue'
import { RouterLink, useRoute, useRouter } from 'vue-router'
import EntrySummaryList from '../components/EntrySummaryList.vue'
import { entryApi } from '../api/entries'

const props = defineProps({
  slug: {
    type: String,
    required: true
  }
})

const route = useRoute()
const router = useRouter()
const detail = ref(null)
const loading = ref(false)
const errorMessage = ref('')
const status = ref('')
const publishedOnly = ref(false)
const sortKey = ref('updatedAt:desc')
const pageSize = ref(12)

const currentPage = computed(() => {
  const parsed = Number.parseInt(route.query.page?.toString() || '1', 10)
  return Number.isNaN(parsed) || parsed < 1 ? 1 : parsed
})

const activeStatus = computed(() => route.query.status?.toString().trim() || '')
const activePublishedOnly = computed(() => route.query.publishedOnly === 'true')
const activeSortBy = computed(() => route.query.sortBy?.toString().trim() || 'updatedAt')
const activeSortOrder = computed(() => route.query.sortOrder?.toString().trim() || 'desc')
const activePageSize = computed(() => {
  const parsed = Number.parseInt(route.query.pageSize?.toString() || '12', 10)
  return Number.isNaN(parsed) || parsed < 1 ? 12 : parsed
})

function parseSortKey(value) {
  const [sortBy, sortOrder] = value.split(':')
  return { sortBy, sortOrder }
}

async function loadDetail() {
  loading.value = true
  errorMessage.value = ''

  try {
    const { sortBy, sortOrder } = parseSortKey(sortKey.value)
    detail.value = await entryApi.getCategoryDetail(props.slug, {
      status: status.value,
      publishedOnly: publishedOnly.value,
      sortBy,
      sortOrder,
      page: currentPage.value,
      pageSize: pageSize.value
    })
  } catch (error) {
    errorMessage.value = error.message
  } finally {
    loading.value = false
  }
}

function applyFilters() {
  const { sortBy, sortOrder } = parseSortKey(sortKey.value)
  router.push({
    name: 'category-detail',
    params: { slug: props.slug },
    query: {
      status: status.value,
      publishedOnly: publishedOnly.value ? 'true' : '',
      sortBy,
      sortOrder,
      page: '1',
      pageSize: String(pageSize.value)
    }
  })
}

function changePage(page) {
  const { sortBy, sortOrder } = parseSortKey(sortKey.value)
  router.push({
    name: 'category-detail',
    params: { slug: props.slug },
    query: {
      status: status.value,
      publishedOnly: publishedOnly.value ? 'true' : '',
      sortBy,
      sortOrder,
      page: String(page),
      pageSize: String(pageSize.value)
    }
  })
}

watch(() => props.slug, loadDetail)
watch(
  () => [route.query.page, route.query.status, route.query.publishedOnly, route.query.sortBy, route.query.sortOrder, route.query.pageSize],
  () => {
    status.value = activeStatus.value
    publishedOnly.value = activePublishedOnly.value
    sortKey.value = `${activeSortBy.value}:${activeSortOrder.value}`
    pageSize.value = activePageSize.value
    loadDetail()
  }
)

onMounted(() => {
  status.value = activeStatus.value
  publishedOnly.value = activePublishedOnly.value
  sortKey.value = `${activeSortBy.value}:${activeSortOrder.value}`
  pageSize.value = activePageSize.value
  loadDetail()
})
</script>
