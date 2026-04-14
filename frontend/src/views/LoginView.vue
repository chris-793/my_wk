<template>
  <section class="auth-layout">
    <div class="auth-panel">
      <p class="eyebrow">身份认证</p>
      <h1>登录后即可编辑词条并执行版本回滚。</h1>
      <p class="muted">你可以先使用默认管理员账号，之后再切换成自己的用户体系。</p>
    </div>

    <form class="auth-form" @submit.prevent="submit">
      <label>
        用户名
        <input v-model.trim="form.username" class="field" autocomplete="username" />
      </label>
      <label>
        密码
        <input v-model="form.password" class="field" type="password" autocomplete="current-password" />
      </label>
      <button class="primary-button" type="submit" :disabled="pending">
        {{ pending ? '登录中...' : '登录' }}
      </button>
      <p v-if="errorMessage" class="error-text">{{ errorMessage }}</p>
      <p class="hint-text">默认管理员：<code>admin / Admin@123456</code></p>
    </form>
  </section>
</template>

<script setup>
import { reactive, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useAuthStore } from '../stores/auth'

const authStore = useAuthStore()
const route = useRoute()
const router = useRouter()

const form = reactive({
  username: 'admin',
  password: 'Admin@123456'
})

const pending = ref(false)
const errorMessage = ref('')

async function submit() {
  pending.value = true
  errorMessage.value = ''

  try {
    await authStore.login(form)
    router.push(route.query.redirect || '/')
  } catch (error) {
    errorMessage.value = error.message
  } finally {
    pending.value = false
  }
}
</script>
