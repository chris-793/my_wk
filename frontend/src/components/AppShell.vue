<template>
  <div class="shell">
    <header class="topbar">
      <RouterLink class="brand" to="/">
        <span class="brand-kicker">知识图谱</span>
        <span class="brand-main">myWiki</span>
      </RouterLink>

      <form class="topbar-search" @submit.prevent="submitGlobalSearch">
        <input
          v-model.trim="globalKeyword"
          class="field topbar-search-input"
          type="search"
          placeholder="全站搜索词条标题或 slug"
        />
        <button class="ghost-button topbar-search-button" type="submit">搜索</button>
      </form>

      <nav class="topnav">
        <RouterLink class="nav-link" to="/">首页</RouterLink>
        <RouterLink class="nav-link" to="/games/animal-town">动物迷城</RouterLink>
        <RouterLink class="nav-link" to="/search">搜索页</RouterLink>
        <RouterLink class="nav-link" to="/categories">分类页</RouterLink>
        <RouterLink class="nav-link" to="/entries/new">新建词条</RouterLink>
        <RouterLink v-if="!authStore.isAuthenticated" class="nav-link nav-cta" to="/login">登录</RouterLink>
        <button v-else class="nav-link nav-button" type="button" @click="handleLogout">
          {{ authStore.displayName }}
        </button>
      </nav>
    </header>
    <main class="content">
      <slot />
    </main>
  </div>
</template>

<script setup>
import { ref, watch } from 'vue'
import { RouterLink, useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '../stores/auth'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()
const globalKeyword = ref('')

authStore.hydrate()

watch(
  () => route.query.keyword,
  (value) => {
    globalKeyword.value = value?.toString().trim() || ''
  },
  { immediate: true }
)

function submitGlobalSearch() {
  router.push({
    name: 'search',
    query: globalKeyword.value ? { keyword: globalKeyword.value, page: '1' } : {}
  })
}

async function handleLogout() {
  await authStore.logout()
  router.push('/')
}
</script>
