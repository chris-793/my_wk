<template>
  <section class="page-stack" v-if="compare">
    <div class="entry-hero">
      <div>
        <p class="eyebrow">版本对比</p>
        <h1>v{{ compare.fromVersion }} → v{{ compare.toVersion }}</h1>
        <p class="muted">
          {{ compare.fromTitle }} → {{ compare.toTitle }}
          <span v-if="compare.titleChanged"> · 标题已变化</span>
        </p>
      </div>
      <div class="entry-actions">
        <button class="ghost-button" type="button" @click="goBack">返回</button>
      </div>
    </div>

    <DiffViewer :compare="compare" />
  </section>

  <section v-else class="paper-card loading-card">
    <p>{{ errorMessage || '正在加载版本对比...' }}</p>
  </section>
</template>

<script setup>
import { onMounted, ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import DiffViewer from '../components/DiffViewer.vue'
import { entryApi } from '../api/entries'

const props = defineProps({
  id: {
    type: [String, Number],
    required: true
  },
  from: {
    type: [String, Number],
    required: true
  },
  to: {
    type: [String, Number],
    required: true
  }
})

const route = useRoute()
const router = useRouter()
const compare = ref(null)
const errorMessage = ref('')

async function loadCompare() {
  errorMessage.value = ''
  try {
    compare.value = await entryApi.compare(props.id, props.from, props.to)
  } catch (error) {
    errorMessage.value = error.message
  }
}

function goBack() {
  const slug = route.query.slug
  if (slug) {
    router.push(`/entries/${slug}`)
    return
  }
  router.back()
}

onMounted(loadCompare)
watch(() => [props.id, props.from, props.to], loadCompare)
</script>
