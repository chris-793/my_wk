<template>
  <div class="empty-state" :class="toneClass">
    <div class="empty-state-mark">{{ icon }}</div>
    <div class="empty-state-copy">
      <h3>{{ title }}</h3>
      <p>{{ description }}</p>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'

const props = defineProps({
  icon: {
    type: String,
    default: '...'
  },
  title: {
    type: String,
    required: true
  },
  description: {
    type: String,
    required: true
  },
  tone: {
    type: String,
    default: 'neutral'
  }
})

const toneClass = computed(() => `empty-state-${props.tone}`)
</script>
