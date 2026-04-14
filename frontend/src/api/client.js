import { getActivePinia } from 'pinia'
import { clearSession, loadSession, saveSession } from '../utils/session'
import { useUiStore } from '../stores/ui'

const API_BASE_URL = import.meta.env.VITE_API_BASE_URL || ''
let refreshPromise = null

async function request(path, options = {}) {
  const retry = options.retry ?? true
  const session = loadSession()
  const headers = {
    'Content-Type': 'application/json',
    ...(options.headers || {})
  }

  if (options.auth !== false && session.accessToken && !headers.Authorization) {
    headers.Authorization = `Bearer ${session.accessToken}`
  }

  const response = await fetch(`${API_BASE_URL}${path}`, {
    ...options,
    headers
  })

  const data = await readJson(response)

  if (response.status === 401 && retry && session.refreshToken && !path.includes('/api/auth/refresh')) {
    const refreshed = await refreshAccessToken(session.refreshToken)
    if (refreshed) {
      return request(path, { ...options, retry: false })
    }
  }

  if (!response.ok || !data.success) {
    pushToast(data.message || '请求失败', 'error')
    throw new Error(data.message || '请求失败')
  }

  return data.data
}

async function refreshAccessToken(refreshToken) {
  if (!refreshToken) {
    clearSession()
    return false
  }

  if (!refreshPromise) {
    refreshPromise = fetch(`${API_BASE_URL}/api/auth/refresh`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ refreshToken })
    })
      .then(readJson)
      .then((payload) => {
        if (!payload.success) {
          throw new Error(payload.message || '登录状态已失效')
        }

        const current = loadSession()
        saveSession({
          ...current,
          accessToken: payload.data.accessToken,
          refreshToken: payload.data.refreshToken
        })
        return true
      })
      .catch(() => {
        clearSession()
        pushToast('登录状态已失效，请重新登录。', 'error')
        return false
      })
      .finally(() => {
        refreshPromise = null
      })
  }

  return refreshPromise
}

async function readJson(response) {
  try {
    return await response.json()
  } catch {
    return {
      success: false,
      message: `HTTP ${response.status}`,
      data: null
    }
  }
}

function pushToast(message, type) {
  if (!getActivePinia()) {
    return
  }
  const uiStore = useUiStore()
  uiStore.pushToast(message, type)
}

export const apiClient = {
  get(path, headers = {}, options = {}) {
    return request(path, { method: 'GET', headers, ...options })
  },
  post(path, body, headers = {}, options = {}) {
    return request(path, {
      method: 'POST',
      body: JSON.stringify(body),
      headers,
      ...options
    })
  },
  put(path, body, headers = {}, options = {}) {
    return request(path, {
      method: 'PUT',
      body: JSON.stringify(body),
      headers,
      ...options
    })
  }
}

export function authHeader(token) {
  return token ? { Authorization: `Bearer ${token}` } : {}
}
