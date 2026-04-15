import { createRouter, createWebHistory } from 'vue-router'
import { useAuthStore } from '../stores/auth'
import HomeView from '../views/HomeView.vue'
import LoginView from '../views/LoginView.vue'
import SearchView from '../views/SearchView.vue'
import CategoryListView from '../views/CategoryListView.vue'
import CategoryDetailView from '../views/CategoryDetailView.vue'
import AnimalTownView from '../views/AnimalTownView.vue'
import EntryDetailView from '../views/EntryDetailView.vue'
import EntryEditorView from '../views/EntryEditorView.vue'
import EntryCompareView from '../views/EntryCompareView.vue'

const router = createRouter({
  history: createWebHistory(),
  routes: [
    { path: '/', name: 'home', component: HomeView },
    { path: '/login', name: 'login', component: LoginView },
    { path: '/search', name: 'search', component: SearchView },
    { path: '/categories', name: 'category-list', component: CategoryListView },
    { path: '/categories/:slug', name: 'category-detail', component: CategoryDetailView, props: true },
    { path: '/games/animal-town', name: 'animal-town', component: AnimalTownView },
    { path: '/entries/new', name: 'entry-create', component: EntryEditorView, meta: { requiresAuth: true } },
    { path: '/entries/:slug', name: 'entry-detail', component: EntryDetailView, props: true },
    { path: '/entries/:id/edit', name: 'entry-edit', component: EntryEditorView, props: true, meta: { requiresAuth: true } },
    { path: '/entries/:id/compare', name: 'entry-compare', component: EntryCompareView, props: route => ({ id: route.params.id, from: route.query.from, to: route.query.to }) }
  ],
  scrollBehavior() {
    return { top: 0 }
  }
})

router.beforeEach((to) => {
  const authStore = useAuthStore()
  authStore.hydrate()

  if (to.meta.requiresAuth && !authStore.isAuthenticated) {
    return {
      name: 'login',
      query: { redirect: to.fullPath }
    }
  }

  return true
})

export default router
