<template>
  <div class="toast-stack">
    <div
      v-for="toast in uiStore.toasts"
      :key="toast.id"
      class="toast-item"
      :class="`toast-${toast.type}`"
    >
      <span>{{ toast.message }}</span>
      <button type="button" class="toast-close" @click="uiStore.removeToast(toast.id)">关闭</button>
    </div>
  </div>
</template>

<script setup>
import { useUiStore } from '../stores/ui'

const uiStore = useUiStore()
</script>
