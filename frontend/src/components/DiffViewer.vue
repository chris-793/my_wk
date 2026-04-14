<template>
  <div class="diff-card">
    <div class="diff-summary">
      <span>新增 {{ compare.addedLines }}</span>
      <span>删除 {{ compare.removedLines }}</span>
      <span>未变化 {{ compare.unchangedLines }}</span>
    </div>
    <div class="diff-lines">
      <div
        v-for="(line, index) in compare.diffLines"
        :key="`${line.type}-${index}`"
        class="diff-line"
        :class="`diff-${line.type.toLowerCase()}`"
      >
        <span class="diff-num">{{ line.fromLineNo ?? '' }}</span>
        <span class="diff-num">{{ line.toLineNo ?? '' }}</span>
        <code class="diff-content">{{ line.content || ' ' }}</code>
      </div>
    </div>
  </div>
</template>

<script setup>
defineProps({
  compare: {
    type: Object,
    required: true
  }
})
</script>
