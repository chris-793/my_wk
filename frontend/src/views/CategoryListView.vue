<template>
  <section class="page-stack">
    <article class="paper-card search-hero">
      <p class="eyebrow">分类导航</p>
      <div class="search-head">
        <div>
          <h1>分类聚合页</h1>
          <p class="muted">在这里集中浏览知识库里的全部分类，并快速进入对应分类详情页。</p>
        </div>
        <RouterLink class="ghost-button" to="/search">返回搜索</RouterLink>
      </div>

      <form class="hero-search" @submit.prevent="loadCategories">
        <input
          v-model.trim="keyword"
          class="field hero-search-input"
          placeholder="筛选分类名，例如：角色、任务、地图"
        />
        <button class="primary-button" type="submit" :disabled="loading">
          {{ loading ? '加载中...' : '筛选分类' }}
        </button>
      </form>
    </article>

    <article class="paper-card">
      <div class="panel-heading">
        <div>
          <h2>分类列表</h2>
          <p class="muted">共收录 {{ categories.length }} 个分类，点击即可查看分类下的词条。</p>
        </div>
      </div>

      <div v-if="loading" class="loading-card">
        <p>正在整理分类数据...</p>
      </div>
      <p v-else-if="errorMessage" class="error-text">{{ errorMessage }}</p>
      <div v-else-if="categories.length" class="directory-list">
        <RouterLink
          v-for="category in categories"
          :key="category.slug"
          class="quick-link-card"
          :to="{ name: 'category-detail', params: { slug: category.slug } }"
        >
          <strong>{{ category.name }}</strong>
          <span class="muted">收录 {{ category.entryCount }} 篇词条</span>
        </RouterLink>
      </div>
      <div v-else class="directory-empty">
        <p class="muted">当前没有符合条件的分类。</p>
      </div>
    </article>
  </section>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { RouterLink } from 'vue-router'
import { entryApi } from '../api/entries'

const keyword = ref('')
const loading = ref(false)
const errorMessage = ref('')
const categories = ref([])

async function loadCategories() {
  loading.value = true
  errorMessage.value = ''

  try {
    categories.value = await entryApi.listCategories({
      keyword: keyword.value,
      limit: 200
    })
  } catch (error) {
    errorMessage.value = error.message
  } finally {
    loading.value = false
  }
}

onMounted(loadCategories)
</script>
