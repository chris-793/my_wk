import { apiClient, authHeader } from './client'

export const authApi = {
  login(payload) {
    return apiClient.post('/api/auth/login', payload, {}, { auth: false })
  },
  refresh(refreshToken) {
    return apiClient.post('/api/auth/refresh', { refreshToken }, {}, { auth: false })
  },
  me(token) {
    return apiClient.get('/api/auth/me', authHeader(token))
  },
  logout(token, refreshToken) {
    return apiClient.post('/api/auth/logout', { refreshToken }, authHeader(token))
  }
}
