import { defineStore } from 'pinia'

let seed = 0

export const useUiStore = defineStore('ui', {
  state: () => ({
    toasts: []
  }),
  actions: {
    pushToast(message, type = 'error', duration = 3200) {
      const id = ++seed
      this.toasts.push({ id, message, type })
      window.setTimeout(() => this.removeToast(id), duration)
    },
    removeToast(id) {
      this.toasts = this.toasts.filter(toast => toast.id !== id)
    }
  }
})
