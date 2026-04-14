<template>
  <section class="editor-layout">
    <div class="editor-header">
      <div>
        <p class="eyebrow">{{ isCreate ? '新建词条' : '编辑词条' }}</p>
        <h1>{{ isCreate ? '发布一篇新的词条内容' : '提交下一个历史版本' }}</h1>
      </div>
      <p class="muted">每一次保存都会生成一个新的、不可变的历史版本。</p>
    </div>

    <form class="editor-grid" @submit.prevent="submit">
      <section class="paper-card editor-form-card">
        <label>
          标题
          <input v-model.trim="form.title" class="field" />
        </label>

        <label v-if="isCreate">
          标识
          <input v-model.trim="form.slug" class="field" />
        </label>

        <label>
          修改说明
          <input v-model.trim="form.summary" class="field" placeholder="这一版改了什么？" />
        </label>

        <label>
          状态
          <select v-model="form.status" class="field">
            <option value="DRAFT">草稿</option>
            <option value="PUBLISHED">已发布</option>
            <option value="PENDING_REVIEW">待审核</option>
            <option value="ARCHIVED">已归档</option>
          </select>
        </label>

        <label>
          Markdown 内容
          <textarea v-model="form.contentMarkdown" class="editor-area"></textarea>
        </label>

        <div class="editor-actions">
          <button class="primary-button" type="submit" :disabled="pending">
            {{ pending ? '保存中...' : (isCreate ? '创建词条' : '保存为新版本') }}
          </button>
          <p v-if="activeTemplateName" class="hint-text">当前已套用模板：{{ activeTemplateName }}</p>
          <p v-if="errorMessage" class="error-text">{{ errorMessage }}</p>
        </div>
      </section>

      <section class="paper-card preview-card">
        <div class="panel-heading">
          <div>
            <h2>预览</h2>
            <p class="muted">这里会按详情页同样的规则解析 `[[词条名]]` 内部链接。</p>
          </div>
          <span v-if="previewPending" class="version-badge">预览更新中</span>
        </div>
        <div class="render-box" v-html="previewHtml" @click="handlePreviewLinkClick"></div>
        <h3>Markdown 原文</h3>
        <pre class="markdown-box">{{ form.contentMarkdown }}</pre>
      </section>
    </form>
  </section>
</template>

<script setup>
import { computed, onBeforeUnmount, onMounted, reactive, ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { entryApi } from '../api/entries'
import { useAuthStore } from '../stores/auth'

const props = defineProps({
  id: {
    type: [String, Number],
    default: null
  }
})

const DEFAULT_CREATE_MARKDOWN = '# 新词条\n'

const authStore = useAuthStore()
authStore.hydrate()

const route = useRoute()
const router = useRouter()
const form = reactive({
  title: '',
  slug: '',
  summary: '',
  status: 'PUBLISHED',
  contentMarkdown: DEFAULT_CREATE_MARKDOWN
})

const pending = ref(false)
const previewPending = ref(false)
const errorMessage = ref('')
const previewHtml = ref('<pre class="wiki-rendered"></pre>')
const lastPrefilledTitle = ref('')
const activeTemplateSlug = ref('')
const activeTemplateName = ref('')
const lastGeneratedMarkdown = ref(DEFAULT_CREATE_MARKDOWN)
const isCreate = computed(() => !props.id)

let previewTimer = null

async function loadEntryForEdit() {
  if (isCreate.value) {
    await applyCreatePrefill(route.query.title, route.query.templateSlug)
    schedulePreview()
    return
  }

  try {
    const detail = await entryApi.getById(props.id)
    form.title = detail.title
    form.slug = detail.slug
    form.summary = detail.summary || ''
    form.status = detail.status
    form.contentMarkdown = detail.contentMarkdown
    schedulePreview()
  } catch (error) {
    errorMessage.value = error.message
  }
}

async function submit() {
  pending.value = true
  errorMessage.value = ''

  try {
    let result
    if (isCreate.value) {
      result = await entryApi.create(authStore.accessToken, form)
    } else {
      result = await entryApi.update(authStore.accessToken, props.id, {
        title: form.title,
        summary: form.summary,
        status: form.status,
        contentMarkdown: form.contentMarkdown
      })
    }
    router.push(`/entries/${result.slug}`)
  } catch (error) {
    errorMessage.value = error.message
  } finally {
    pending.value = false
  }
}

async function applyCreatePrefill(rawTitle, rawTemplateSlug) {
  if (!isCreate.value) {
    return
  }

  const title = typeof rawTitle === 'string' ? rawTitle.trim() : ''
  const templateSlug = typeof rawTemplateSlug === 'string' ? rawTemplateSlug.trim() : ''

  if (title) {
    applyTitlePrefill(title)
  }

  if (templateSlug) {
    await applyTemplatePrefill(templateSlug, title)
    return
  }

  activeTemplateSlug.value = ''
  activeTemplateName.value = ''
}

function applyTitlePrefill(title) {
  const previousTitle = lastPrefilledTitle.value
  const previousDefaultMarkdown = previousTitle ? `# ${previousTitle}\n` : DEFAULT_CREATE_MARKDOWN

  form.title = title
  if (!form.slug || form.slug === generateSlug(previousTitle) || form.slug === previousTitle) {
    form.slug = generateSlug(title)
  }
  if (!form.contentMarkdown || form.contentMarkdown === previousDefaultMarkdown || form.contentMarkdown === lastGeneratedMarkdown.value) {
    form.contentMarkdown = `# ${title}\n`
    lastGeneratedMarkdown.value = form.contentMarkdown
  }

  lastPrefilledTitle.value = title
}

async function applyTemplatePrefill(templateSlug, title) {
  try {
    const template = await entryApi.getBySlug(templateSlug)
    const generatedMarkdown = buildMarkdownFromTemplate(template.contentMarkdown, title)
    const safeToOverwrite = !form.contentMarkdown
      || form.contentMarkdown === DEFAULT_CREATE_MARKDOWN
      || form.contentMarkdown === lastGeneratedMarkdown.value
      || form.contentMarkdown === `# ${lastPrefilledTitle.value}\n`

    if (safeToOverwrite) {
      form.contentMarkdown = generatedMarkdown
      lastGeneratedMarkdown.value = generatedMarkdown
    }

    if (!form.summary) {
      form.summary = `基于模板“${template.title}”初始化`
    }

    activeTemplateSlug.value = templateSlug
    activeTemplateName.value = template.title
  } catch (error) {
    errorMessage.value = error.message
  }
}

function buildMarkdownFromTemplate(templateMarkdown, title) {
  if (!templateMarkdown) {
    return title ? `# ${title}\n` : DEFAULT_CREATE_MARKDOWN
  }

  if (!title) {
    return templateMarkdown
  }

  return templateMarkdown.replace(/^#\s+.*/m, `# ${title}`)
}

function generateSlug(title) {
  return (title || '')
    .trim()
    .toLowerCase()
    .replace(/[^\p{Letter}\p{Number}\s-]+/gu, '')
    .replace(/\s+/g, '-')
    .replace(/-+/g, '-')
}

function schedulePreview() {
  if (previewTimer) {
    clearTimeout(previewTimer)
  }
  previewTimer = setTimeout(loadPreview, 180)
}

async function loadPreview() {
  previewPending.value = true

  try {
    const preview = await entryApi.preview({
      contentMarkdown: form.contentMarkdown
    })
    previewHtml.value = preview.contentHtml || '<pre class="wiki-rendered"></pre>'
  } catch (error) {
    previewHtml.value = '<pre class="wiki-rendered"></pre>'
    errorMessage.value = error.message
  } finally {
    previewPending.value = false
  }
}

function handlePreviewLinkClick(event) {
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

onMounted(loadEntryForEdit)
watch(() => form.contentMarkdown, schedulePreview)
watch(
  () => [route.query.title, route.query.templateSlug],
  async ([title, templateSlug]) => {
    await applyCreatePrefill(title, templateSlug)
    schedulePreview()
  }
)
onBeforeUnmount(() => {
  if (previewTimer) {
    clearTimeout(previewTimer)
  }
})
</script>
