const STORAGE_KEY = 'mywiki.recent-searches'
const MAX_ITEMS = 6

export function loadRecentSearches() {
  try {
    const raw = localStorage.getItem(STORAGE_KEY)
    if (!raw) {
      return []
    }
    const parsed = JSON.parse(raw)
    return Array.isArray(parsed) ? parsed.filter(Boolean).slice(0, MAX_ITEMS) : []
  } catch {
    return []
  }
}

export function saveRecentSearch(keyword) {
  const normalized = keyword?.trim()
  if (!normalized) {
    return loadRecentSearches()
  }

  const merged = [
    normalized,
    ...loadRecentSearches().filter(item => item !== normalized)
  ].slice(0, MAX_ITEMS)

  localStorage.setItem(STORAGE_KEY, JSON.stringify(merged))
  return merged
}
