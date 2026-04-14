<template>
  <div class="app-frame">
    <div class="ambient ambient-left"></div>
    <div class="ambient ambient-right"></div>
    <GlobalToast />
    <AppShell>
      <RouterView />
    </AppShell>
  </div>
</template>

<script setup>
import { RouterView } from 'vue-router'
import AppShell from './components/AppShell.vue'
import GlobalToast from './components/GlobalToast.vue'
</script>
