import { defineStore } from 'pinia'
import { authApi } from '../api/auth'
import { clearSession, loadSession, saveSession } from '../utils/session'

export const useAuthStore = defineStore('auth', {
  state: () => ({
    accessToken: '',
    refreshToken: '',
    profile: null,
    hydrated: false
  }),
  getters: {
    isAuthenticated: (state) => Boolean(state.accessToken),
    displayName: (state) => state.profile?.nickname || state.profile?.username || '访客',
    permissions: (state) => state.profile?.permissions || []
  },
  actions: {
    hydrate() {
      if (this.hydrated) {
        return
      }
      const parsed = loadSession()
      this.accessToken = parsed.accessToken
      this.refreshToken = parsed.refreshToken
      this.profile = parsed.profile
      this.hydrated = true
    },
    persist() {
      saveSession({
        accessToken: this.accessToken,
        refreshToken: this.refreshToken,
        profile: this.profile
      })
    },
    async login(payload) {
      const response = await authApi.login(payload)
      this.accessToken = response.accessToken
      this.refreshToken = response.refreshToken
      this.persist()
      await this.fetchProfile()
      return response
    },
    async fetchProfile() {
      if (!this.accessToken) {
        return null
      }
      this.profile = await authApi.me(this.accessToken)
      this.persist()
      return this.profile
    },
    async refreshSession() {
      if (!this.refreshToken) {
        return null
      }
      const response = await authApi.refresh(this.refreshToken)
      this.accessToken = response.accessToken
      this.refreshToken = response.refreshToken
      this.persist()
      return response
    },
    async logout() {
      try {
        if (this.accessToken || this.refreshToken) {
          await authApi.logout(this.accessToken, this.refreshToken)
        }
      } finally {
        this.$reset()
        this.hydrated = true
        clearSession()
      }
    }
  }
})
