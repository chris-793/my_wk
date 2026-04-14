const STORAGE_KEY = 'mywiki-auth'

export function loadSession() {
  const raw = localStorage.getItem(STORAGE_KEY)
  if (!raw) {
    return {
      accessToken: '',
      refreshToken: '',
      profile: null
    }
  }

  try {
    const parsed = JSON.parse(raw)
    return {
      accessToken: parsed.accessToken || '',
      refreshToken: parsed.refreshToken || '',
      profile: parsed.profile || null
    }
  } catch {
    localStorage.removeItem(STORAGE_KEY)
    return {
      accessToken: '',
      refreshToken: '',
      profile: null
    }
  }
}

export function saveSession(session) {
  localStorage.setItem(
    STORAGE_KEY,
    JSON.stringify({
      accessToken: session.accessToken || '',
      refreshToken: session.refreshToken || '',
      profile: session.profile || null
    })
  )
}

export function clearSession() {
  localStorage.removeItem(STORAGE_KEY)
}
