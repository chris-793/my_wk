<template>
  <section class="hero-panel">
    <div class="hero-copy">
      <p class="eyebrow">私有知识库</p>
      <h1>把团队知识沉淀成可追踪、可回滚、可检索的内容资产。</h1>
      <p class="hero-text">
        现在首页已经接上真实词条数据，同时也把“动物迷城”做成了独立专题入口。
        你可以从最近更新继续维护内容，也可以直接进入游戏模块搭建角色、地图和任务资料。
      </p>
      <form class="hero-search" @submit.prevent="submitSearch">
        <input
          v-model.trim="keyword"
          class="field hero-search-input"
          placeholder="搜索词条标题或 slug，例如：动物迷城"
        />
        <button class="primary-button" type="submit">搜索词条</button>
      </form>
      <div v-if="recentKeywords.length" class="search-chips">
        <button
          v-for="item in recentKeywords"
          :key="item"
          class="chip-button"
          type="button"
          @click="searchByKeyword(item)"
        >
          {{ item }}
        </button>
      </div>
      <div class="hero-actions">
        <RouterLink class="ghost-button" to="/games/animal-town">进入动物迷城专题</RouterLink>
        <RouterLink class="ghost-button" to="/search">进入搜索页</RouterLink>
        <RouterLink class="ghost-button" to="/entries/new">新建词条</RouterLink>
      </div>
    </div>

    <div class="hero-card">
      <h2>当前亮点</h2>
      <ul class="feature-list">
        <li>已接入 JWT 登录、刷新令牌与退出登录链路</li>
        <li>支持历史版本查看、差异对比与回滚生成新版本</li>
        <li>动物迷城专题已经有独立入口，可直接开始搭建游戏 wiki</li>
      </ul>
    </div>
  </section>

  <section class="home-grid">
    <article class="paper-card">
      <div class="panel-heading">
        <div>
          <h2>最近更新</h2>
          <p class="muted">按更新时间展示最近维护过的词条。</p>
        </div>
        <RouterLink class="ghost-button" to="/search">查看全部</RouterLink>
      </div>

      <div v-if="loading" class="loading-card">
        <EmptyStatePanel
          icon="..."
          title="正在加载词条"
          description="我们正在整理最近更新的内容，马上就好。"
        />
      </div>
      <p v-else-if="errorMessage" class="error-text">{{ errorMessage }}</p>
      <EmptyStatePanel
        v-else-if="items.length === 0"
        icon="::"
        title="还没有词条"
        description="先创建第一篇内容，首页这里就会开始出现最近更新。"
      />
      <EntrySummaryList v-else :items="items" />
    </article>

    <aside class="sidebar-stack">
      <section class="paper-card">
        <h2>快捷入口</h2>
        <div class="quick-links">
          <RouterLink class="quick-link-card" to="/games/animal-town">
            <strong>动物迷城专题</strong>
            <span>进入角色、地图、任务、结局路线的游戏 wiki 模块</span>
          </RouterLink>
          <RouterLink class="quick-link-card" to="/entries/new">
            <strong>创建内容</strong>
            <span>新建一篇词条并立刻生成版本 v1</span>
          </RouterLink>
          <RouterLink class="quick-link-card" to="/search">
            <strong>搜索词条</strong>
            <span>进入独立搜索页按标题或 slug 浏览内容</span>
          </RouterLink>
        </div>
      </section>

      <section class="paper-card">
        <h2>使用建议</h2>
        <ul class="feature-list compact-list">
          <li>先为动物迷城搭好“专题首页、角色、地图、任务、结局”五类骨架词条</li>
          <li>标题适合给人看，slug 适合做稳定链接；专题词条建议使用统一前缀</li>
          <li>如果后面接全文检索，这个首页可以自然升级成多个专题并列的知识入口</li>
        </ul>
      </section>
    </aside>
  </section>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { RouterLink, useRouter } from 'vue-router'
import EmptyStatePanel from '../components/EmptyStatePanel.vue'
import EntrySummaryList from '../components/EntrySummaryList.vue'
import { entryApi } from '../api/entries'
import { loadRecentSearches, saveRecentSearch } from '../utils/searchHistory'

const router = useRouter()
const keyword = ref('')
const loading = ref(false)
const errorMessage = ref('')
const listData = ref({ items: [], total: 0, page: 1, pageSize: 6, totalPages: 0, hasNext: false })
const recentKeywords = ref([])

const items = computed(() => listData.value.items || [])

async function loadEntries() {
  loading.value = true
  errorMessage.value = ''
  try {
    listData.value = await entryApi.list({ page: 1, pageSize: 6, sortBy: 'updatedAt', sortOrder: 'desc' })
  } catch (error) {
    errorMessage.value = error.message
  } finally {
    loading.value = false
  }
}

function submitSearch() {
  if (keyword.value) {
    recentKeywords.value = saveRecentSearch(keyword.value)
  }
  router.push({
    name: 'search',
    query: keyword.value ? { keyword: keyword.value, page: '1' } : {}
  })
}

function searchByKeyword(value) {
  keyword.value = value
  submitSearch()
}

onMounted(() => {
  recentKeywords.value = loadRecentSearches()
  loadEntries()
})
</script>
