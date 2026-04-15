import { apiClient, authHeader } from './client'

function buildQuery(params) {
  const searchParams = new URLSearchParams()
  Object.entries(params).forEach(([key, value]) => {
    if (value !== undefined && value !== null && value !== '' && value !== false) {
      searchParams.set(key, value)
    }
  })
  const query = searchParams.toString()
  return query ? `?${query}` : ''
}

export const entryApi = {
  list(params = {}) {
    return apiClient.get(`/api/entries${buildQuery(params)}`)
  },
  listCategories(params = {}) {
    return apiClient.get(`/api/entries/categories${buildQuery(params)}`)
  },
  getCategoryDetail(slug, params = {}) {
    return apiClient.get(`/api/entries/categories/slug/${slug}${buildQuery(params)}`)
  },
  getBySlug(slug) {
    return apiClient.get(`/api/entries/slug/${slug}`)
  },
  getById(id) {
    return apiClient.get(`/api/entries/${id}`)
  },
  getVersions(id) {
    return apiClient.get(`/api/entries/${id}/versions`)
  },
  getVersionDetail(id, versionNo) {
    return apiClient.get(`/api/entries/${id}/versions/${versionNo}`)
  },
  compare(id, from, to) {
    return apiClient.get(`/api/entries/${id}/compare?from=${from}&to=${to}`)
  },
  preview(payload) {
    return apiClient.post('/api/entries/preview', payload)
  },
  create(token, payload) {
    return apiClient.post('/api/entries', payload, authHeader(token))
  },
  batchCreate(token, payload) {
    return apiClient.post('/api/entries/batch', payload, authHeader(token))
  },
  update(token, id, payload) {
    return apiClient.put(`/api/entries/${id}`, payload, authHeader(token))
  },
  rollback(token, id, payload) {
    return apiClient.post(`/api/entries/${id}/rollback`, payload, authHeader(token))
  }
}
