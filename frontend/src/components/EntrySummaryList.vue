<template>
  <div class="entry-list">
    <RouterLink
      v-for="item in items"
      :key="item.id"
      class="entry-list-item"
      :to="`/entries/${item.slug}`"
    >
      <div class="entry-list-top">
        <strong v-html="highlightText(item.title)"></strong>
        <span class="status-pill">{{ formatStatus(item.status) }}</span>
      </div>
      <p class="entry-list-summary" v-html="highlightText(truncateSummary(item.summary || '暂无版本说明'))"></p>
      <div class="entry-meta">
        <span v-html="highlightLabelValue('slug：', item.slug)"></span>
        <span>版本 v{{ item.currentVersion }}</span>
        <span>更新于 {{ formatDate(item.updatedAt) }}</span>
      </div>
    </RouterLink>
  </div>
</template>

<script setup>
import { RouterLink } from 'vue-router'

const props = defineProps({
  items: {
    type: Array,
    required: true
  },
  keyword: {
    type: String,
    default: ''
  }
})

const statusLabels = {
  DRAFT: '草稿',
  PUBLISHED: '已发布',
  PENDING_REVIEW: '待审核',
  ARCHIVED: '已归档'
}

function formatStatus(status) {
  return statusLabels[status] || status
}

function formatDate(value) {
  if (!value) {
    return '未知时间'
  }
  return new Date(value).toLocaleString('zh-CN', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
    hour: '2-digit',
    minute: '2-digit'
  })
}

function truncateSummary(text) {
  const raw = String(text ?? '')
  if (raw.length <= 96) {
    return raw
  }
  return `${raw.slice(0, 96)}...`
}

function escapeHtml(text) {
  return String(text ?? '')
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
}

function escapeRegExp(text) {
  return text.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')
}

function highlightText(text) {
  const safeText = escapeHtml(text)
  const normalizedKeyword = props.keyword.trim()
  if (!normalizedKeyword) {
    return safeText
  }

  const pattern = new RegExp(`(${escapeRegExp(normalizedKeyword)})`, 'ig')
  return safeText.replace(pattern, '<mark class="text-highlight">$1</mark>')
}

function highlightLabelValue(label, value) {
  return `${escapeHtml(label)}${highlightText(value)}`
}
</script>
