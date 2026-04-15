<template>
  <section v-if="entry" class="page-stack">
    <div class="entry-hero">
      <div>
        <p class="eyebrow">词条</p>
        <h1>{{ entry.title }}</h1>
        <p class="muted">
          状态 {{ formatStatus(entry.status) }} / 当前版本 v{{ entry.currentVersion }} / 编辑者 #{{ entry.editorId }}
        </p>
        <div v-if="entry.categories?.length" class="hero-actions">
          <RouterLink
            v-for="category in entry.categories"
            :key="category.slug"
            class="filter-pill filter-pill-soft"
            :to="{ name: 'category-detail', params: { slug: category.slug } }"
          >
            {{ category.name }}
          </RouterLink>
        </div>
      </div>
      <div class="entry-actions">
        <RouterLink
          v-if="authStore.isAuthenticated"
          class="primary-button"
          :to="`/entries/${entry.id}/edit`"
        >
          编辑词条
        </RouterLink>
      </div>
    </div>

    <div class="entry-grid">
      <article class="paper-card">
        <div class="panel-heading">
          <div>
            <h2>{{ selectedVersion?.versionNo === entry.currentVersion ? '当前内容' : `预览 v${selectedVersion?.versionNo}` }}</h2>
            <p class="muted">{{ previewDetail.summary || '无修改说明' }}</p>
          </div>
          <span class="version-badge">v{{ selectedVersion?.versionNo || entry.currentVersion }}</span>
        </div>
        <div class="render-box" v-html="previewDetail.contentHtml" @click="handleRenderedLinkClick"></div>
        <h3>Markdown 原文</h3>
        <pre class="markdown-box">{{ previewDetail.contentMarkdown }}</pre>
      </article>

      <aside class="sidebar-stack">
        <section class="paper-card">
          <div class="panel-heading">
            <div>
              <h2>引用到这里的词条</h2>
              <p class="muted">这些词条在正文中通过内部链接指向了当前词条。</p>
            </div>
            <span class="results-badge">{{ entry.referencedBy?.length || 0 }}</span>
          </div>

          <div v-if="entry.referencedBy?.length" class="quick-links compact-list">
            <RouterLink
              v-for="linkedEntry in entry.referencedBy"
              :key="linkedEntry.id"
              class="quick-link-card"
              :to="`/entries/${linkedEntry.slug}`"
            >
              <strong>{{ linkedEntry.title }}</strong>
              <span class="muted">{{ linkedEntry.summary || '暂无摘要' }}</span>
              <small class="entry-meta">状态 {{ formatStatus(linkedEntry.status) }} / v{{ linkedEntry.currentVersion }}</small>
            </RouterLink>
          </div>
          <div v-else class="empty-state">
            <span class="empty-state-mark">LINK</span>
            <div class="empty-state-copy">
              <h3>还没有反向引用</h3>
              <p>等其他词条使用 `[[{{ entry.title }}]]` 链接到这里后，这里就会出现回链列表。</p>
            </div>
          </div>
        </section>

        <section class="paper-card">
          <div class="panel-heading">
            <div>
              <h2>版本历史</h2>
              <p class="muted">选择任意版本即可查看详情或发起对比。</p>
            </div>
          </div>
          <div class="version-list">
            <button
              v-for="version in versions"
              :key="version.id"
              class="version-item"
              :class="{ 'version-item-active': version.versionNo === selectedVersionNo }"
              type="button"
              @click="selectVersion(version)"
            >
              <strong>v{{ version.versionNo }}</strong>
              <span>{{ version.summary || '无修改说明' }}</span>
              <small v-if="version.isRollback">由版本 ID {{ version.sourceVersionId }} 回滚生成</small>
            </button>
          </div>
        </section>

        <section class="paper-card">
          <h2>版本对比</h2>
          <div class="compare-form">
            <label>
              从
              <select v-model="compareFrom" class="field field-compact">
                <option v-for="version in versions" :key="`from-${version.id}`" :value="version.versionNo">
                  v{{ version.versionNo }}
                </option>
              </select>
            </label>
            <label>
              到
              <select v-model="compareTo" class="field field-compact">
                <option v-for="version in versions" :key="`to-${version.id}`" :value="version.versionNo">
                  v{{ version.versionNo }}
                </option>
              </select>
            </label>
            <RouterLink
              class="ghost-button"
              :to="`/entries/${entry.id}/compare?from=${compareFrom}&to=${compareTo}&slug=${entry.slug}`"
            >
              打开对比页
            </RouterLink>
          </div>
        </section>

        <section v-if="selectedVersion" class="paper-card">
          <h2>版本回滚</h2>
          <p class="muted">
            回滚不会覆盖旧数据，而是基于 <strong>v{{ selectedVersion.versionNo }}</strong> 生成一个全新的版本。
          </p>
          <label>
            回滚说明
            <input v-model.trim="rollbackSummary" class="field" placeholder="回滚到所选版本" />
          </label>
          <label>
            状态
            <select v-model="rollbackStatus" class="field field-compact">
              <option value="PUBLISHED">已发布</option>
              <option value="DRAFT">草稿</option>
              <option value="PENDING_REVIEW">待审核</option>
              <option value="ARCHIVED">已归档</option>
            </select>
          </label>
          <button
            class="ghost-button rollback-button"
            type="button"
            :disabled="rollbackPending || !canRollbackSelection"
            @click="rollbackSelectedVersion"
          >
            {{ rollbackPending ? '回滚中...' : `回滚到 v${selectedVersion.versionNo}` }}
          </button>
          <p v-if="!authStore.isAuthenticated" class="hint-text">请先以管理员身份登录后再执行回滚。</p>
          <p v-else-if="!hasRollbackPermission" class="hint-text">当前账号没有回滚权限。</p>
          <p v-else-if="selectedVersion.versionNo === entry.currentVersion" class="hint-text">请先选择一个更早的版本。</p>
          <p v-if="rollbackMessage" class="success-text">{{ rollbackMessage }}</p>
          <p v-if="errorMessage" class="error-text">{{ errorMessage }}</p>
        </section>
      </aside>
    </div>
  </section>

  <section v-else class="paper-card loading-card">
    <p>{{ errorMessage || '正在加载词条...' }}</p>
  </section>
</template>

<script setup>
import { computed, onMounted, ref, watch } from 'vue'
import { RouterLink, useRouter } from 'vue-router'
import { entryApi } from '../api/entries'
import { useAuthStore } from '../stores/auth'

const props = defineProps({
  slug: {
    type: String,
    required: true
  }
})

const authStore = useAuthStore()
authStore.hydrate()

const router = useRouter()
const entry = ref(null)
const previewDetail = ref(null)
const versions = ref([])
const selectedVersion = ref(null)
const selectedVersionNo = ref(null)
const errorMessage = ref('')
const rollbackMessage = ref('')
const compareFrom = ref(1)
const compareTo = ref(1)
const rollbackSummary = ref('')
const rollbackStatus = ref('PUBLISHED')
const rollbackPending = ref(false)

const statusLabels = {
  DRAFT: '草稿',
  PUBLISHED: '已发布',
  PENDING_REVIEW: '待审核',
  ARCHIVED: '已归档'
}

const hasRollbackPermission = computed(() => authStore.permissions.includes('entry:rollback'))
const canRollbackSelection = computed(() => {
  return authStore.isAuthenticated
    && hasRollbackPermission.value
    && entry.value
    && selectedVersion.value
    && selectedVersion.value.versionNo !== entry.value.currentVersion
})

async function loadEntry() {
  errorMessage.value = ''
  rollbackMessage.value = ''

  try {
    const detail = await entryApi.getBySlug(props.slug)
    entry.value = detail
    previewDetail.value = detail
    rollbackStatus.value = detail.status
    versions.value = await entryApi.getVersions(detail.id)

    if (versions.value.length > 0) {
      const latestVersion = versions.value[0]
      const oldestVersion = versions.value[versions.value.length - 1]
      selectedVersion.value = latestVersion
      selectedVersionNo.value = latestVersion.versionNo
      compareFrom.value = oldestVersion.versionNo
      compareTo.value = latestVersion.versionNo
      rollbackSummary.value = `回滚到 v${latestVersion.versionNo}`
    }
  } catch (error) {
    errorMessage.value = error.message
  }
}

async function selectVersion(version) {
  if (!entry.value) {
    return
  }

  selectedVersion.value = version
  selectedVersionNo.value = version.versionNo
  compareTo.value = version.versionNo
  rollbackSummary.value = `回滚到 v${version.versionNo}`
  rollbackMessage.value = ''

  try {
    previewDetail.value = await entryApi.getVersionDetail(entry.value.id, version.versionNo)
  } catch (error) {
    errorMessage.value = error.message
  }
}

async function rollbackSelectedVersion() {
  if (!canRollbackSelection.value) {
    return
  }

  rollbackPending.value = true
  errorMessage.value = ''
  rollbackMessage.value = ''

  try {
    await entryApi.rollback(authStore.accessToken, entry.value.id, {
      targetVersionNo: selectedVersion.value.versionNo,
      summary: rollbackSummary.value,
      status: rollbackStatus.value
    })
    rollbackMessage.value = `已回滚到 v${selectedVersion.value.versionNo}`
    await loadEntry()
  } catch (error) {
    errorMessage.value = error.message
  } finally {
    rollbackPending.value = false
  }
}

function handleRenderedLinkClick(event) {
  const anchor = event.target.closest('a[data-router-link="true"]')
  if (!anchor) {
    return
  }

  const href = anchor.getAttribute('href')
  if (!href) {
    return
  }

  event.preventDefault()
  router.push(href)
}

function formatStatus(status) {
  return statusLabels[status] || status
}

onMounted(loadEntry)
watch(() => props.slug, loadEntry)
</script>
