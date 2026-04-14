<template>
  <section class="page-stack">
    <section class="hero-panel animal-module-hero">
      <div class="hero-copy">
        <p class="eyebrow">游戏专题</p>
        <h1>动物迷城 Wiki</h1>
        <p class="hero-text">
          这里作为“动物迷城”游戏资料的总入口。我们已经把专题骨架、二级子页、系统页和资料模板分层搭好了，
          现在可以围绕角色、地图、任务、结局、道具、技能和阵营继续往里补内容。
        </p>
        <form class="hero-search" @submit.prevent="submitSearch">
          <input
            v-model.trim="keyword"
            class="field hero-search-input"
            placeholder="搜索动物迷城相关词条，例如：狐狸、监狱、主线"
          />
          <button class="primary-button" type="submit">搜索专题内容</button>
        </form>
        <div class="hero-actions">
          <RouterLink class="ghost-button" :to="{ name: 'search', query: { keyword: '动物迷城', page: '1' } }">
            查看全部相关词条
          </RouterLink>
          <RouterLink class="ghost-button" :to="createLink('动物迷城/专题首页')">
            新建专题首页词条
          </RouterLink>
        </div>
      </div>

      <div class="hero-card">
        <h2>当前模块结构</h2>
        <ul class="feature-list">
          <li>一级目录：专题首页、新手入门、核心机制、角色图鉴、地图总览、任务攻略、结局路线</li>
          <li>系统目录：道具总览、技能总览、阵营关系</li>
          <li>二级子页：主角、关键 NPC、牢房区、工坊、主线、支线，以及道具、技能、阵营的拆分页</li>
          <li>模板页面：角色属性、任务流程、地图点位、结局条件</li>
        </ul>
      </div>
    </section>

    <section class="paper-card">
      <div class="panel-heading">
        <div>
          <h2>专题概览</h2>
          <p class="muted">这里按当前已存在的词条实时计算，方便快速判断内容积累进度。</p>
        </div>
      </div>

      <div class="stats-grid">
        <article v-for="stat in statCards" :key="stat.label" class="stat-card">
          <strong class="stat-value">{{ stat.value }}</strong>
          <span class="stat-label">{{ stat.label }}</span>
          <small class="muted">{{ stat.hint }}</small>
        </article>
      </div>

      <p class="hint-text progress-note">
        已覆盖 {{ populatedSectionCount }}/{{ directorySections.length }} 个专题分区，
        后续继续录入时，目录区会自动把新词条归类进来。
      </p>

      <div class="progress-board">
        <section class="progress-column">
          <div class="panel-heading">
            <div>
              <h3>分区进度</h3>
              <p class="muted">一眼看出哪些分区已经有内容，哪些还需要补第一批词条。</p>
            </div>
          </div>
          <div class="progress-list">
            <article v-for="section in sectionProgressItems" :key="section.key" class="progress-item">
              <div class="progress-item-head">
                <div>
                  <strong>{{ section.title }}</strong>
                  <p class="muted">{{ section.description }}</p>
                </div>
                <span :class="['status-pill', section.empty ? 'status-pill-warn' : 'status-pill-ok']">
                  {{ section.empty ? '待补充' : '已覆盖' }}
                </span>
              </div>
              <div class="entry-meta">
                <span>当前词条：{{ section.count }}</span>
                <span>推荐起手：{{ section.seedHint }}</span>
              </div>
              <div class="hero-actions">
                <RouterLink class="ghost-button" :to="createLink(section.createTitle)">
                  新建首条
                </RouterLink>
                <RouterLink class="ghost-button" :to="{ name: 'search', query: { keyword: section.searchKeyword, page: '1' } }">
                  查看分区
                </RouterLink>
              </div>
            </article>
          </div>
        </section>

        <section class="progress-column">
          <div class="panel-heading">
            <div>
              <h3>模板覆盖情况</h3>
              <p class="muted">这里会判断模板对应的内容分区是否已经有实际词条可继续扩写。</p>
            </div>
          </div>
          <div class="progress-list">
            <article v-for="item in templateCoverageItems" :key="item.slug" class="progress-item">
              <div class="progress-item-head">
                <div>
                  <strong>{{ item.title }}</strong>
                  <p class="muted">{{ item.description }}</p>
                </div>
                <span :class="['status-pill', item.covered ? 'status-pill-ok' : 'status-pill-warn']">
                  {{ item.covered ? '可继续扩写' : '待落地' }}
                </span>
              </div>
              <div class="entry-meta">
                <span>关联分区：{{ item.targetLabel }}</span>
                <span>已落地词条：{{ item.matchCount }}</span>
              </div>
              <div class="hero-actions">
                <RouterLink class="ghost-button" :to="`/entries/${item.slug}`">
                  查看模板
                </RouterLink>
                <RouterLink class="primary-button" :to="createFromTemplateLink(item)">
                  基于模板创建
                </RouterLink>
              </div>
            </article>
          </div>
        </section>
      </div>
    </section>

    <section class="paper-card">
      <div class="panel-heading">
        <div>
          <h2>批量创建助手</h2>
          <p class="muted">先选分区和模板，再把一组名称贴进来，就能批量创建对应词条。</p>
        </div>
        <span class="results-badge">{{ batchPreviewItems.length }}</span>
      </div>

      <div class="batch-assistant">
        <div class="batch-form">
          <label class="filter-field">
            <span>创建类型</span>
            <select v-model="selectedBatchPresetKey" class="field field-compact">
              <option v-for="preset in batchPresets" :key="preset.key" :value="preset.key">
                {{ preset.label }}
              </option>
            </select>
          </label>

          <label class="filter-field">
            <span>名称列表</span>
            <textarea
              v-model="batchInput"
              class="editor-area batch-textarea"
              :placeholder="selectedBatchPreset.placeholder"
            />
          </label>

          <p class="hint-text">
            当前会按 `{{ selectedBatchPreset.prefix }}名称` 的形式生成词条标题，并默认套用模板
            “{{ selectedBatchPreset.templateTitle }}”。
          </p>

          <div class="hero-actions">
            <button class="primary-button" type="button" :disabled="batchSubmitting || !batchPreviewItems.length" @click="submitBatchCreate">
              {{ batchSubmitting ? '正在批量创建...' : '一键落库创建' }}
            </button>
            <button class="ghost-button" type="button" @click="fillBatchExample">
              填入示例
            </button>
          </div>

          <p v-if="batchResultMessage" class="success-text">{{ batchResultMessage }}</p>
        </div>

        <div class="batch-preview">
          <div class="panel-heading">
            <div>
              <h3>生成预览</h3>
              <p class="muted">{{ selectedBatchPreset.description }}</p>
            </div>
          </div>

          <div v-if="batchPreviewItems.length" class="batch-preview-grid">
            <RouterLink
              v-for="item in batchPreviewItems"
              :key="item.title"
              class="quick-link-card"
              :to="item.route"
            >
              <strong>{{ item.title }}</strong>
              <span class="muted">模板：{{ item.templateTitle }}</span>
              <small class="entry-meta">slug 预览：{{ item.slugPreview }}</small>
            </RouterLink>
          </div>
          <div v-else class="directory-empty">
            <p class="muted">输入一组名称后，这里会生成批量创建预览。例如“狐狸”“老猫”“医务室”。</p>
          </div>
        </div>
      </div>
    </section>

    <section class="paper-card">
      <div class="panel-heading">
        <div>
          <h2>待完善清单</h2>
          <p class="muted">这里会把骨架词条、模板词条和缺摘要的内容挑出来，方便你按优先级继续完善。</p>
        </div>
        <span class="results-badge">{{ todoItems.length }}</span>
      </div>

      <div v-if="todoItems.length" class="todo-grid">
        <article v-for="item in todoItems" :key="item.id" class="todo-card">
          <div class="progress-item-head">
            <div>
              <strong>{{ item.title }}</strong>
              <p class="muted">{{ item.reason }}</p>
            </div>
            <span :class="['status-pill', item.level === 'high' ? 'status-pill-warn' : 'status-pill-ok']">
              {{ item.level === 'high' ? '优先补充' : '继续完善' }}
            </span>
          </div>
          <div class="entry-meta">
            <span>状态：{{ formatStatus(item.status) }}</span>
            <span>版本：v{{ item.currentVersion }}</span>
          </div>
          <div class="hero-actions">
            <RouterLink class="ghost-button" :to="`/entries/${item.slug}`">
              查看词条
            </RouterLink>
            <RouterLink class="primary-button" :to="{ name: 'entry-edit', params: { id: item.id } }">
              继续编辑
            </RouterLink>
          </div>
        </article>
      </div>
      <div v-else class="directory-empty">
        <p class="muted">目前没有明显的待完善项，说明这个专题的骨架已经被你填得很扎实了。</p>
      </div>
    </section>

    <section class="home-grid">
      <article class="paper-card">
        <div class="panel-heading">
          <div>
            <h2>专题目录</h2>
            <p class="muted">这里会自动汇总数据库里已经存在的动物迷城词条，方便快速查看目前进度。</p>
          </div>
          <span class="results-badge">{{ directoryEntries.length }}</span>
        </div>

        <div v-if="directoryLoading" class="loading-card">
          <p class="muted">正在整理专题目录...</p>
        </div>
        <p v-else-if="directoryErrorMessage" class="error-text">{{ directoryErrorMessage }}</p>
        <div v-else class="directory-grid">
          <article v-for="section in directorySections" :key="section.key" class="directory-card">
            <div class="directory-card-head">
              <div>
                <h3>{{ section.title }}</h3>
                <p class="muted">{{ section.description }}</p>
              </div>
              <span class="status-pill">{{ section.items.length }}</span>
            </div>

            <div v-if="section.items.length" class="directory-list">
              <RouterLink
                v-for="item in section.items"
                :key="item.id"
                class="quick-link-card"
                :to="`/entries/${item.slug}`"
              >
                <strong>{{ item.title }}</strong>
                <small class="entry-meta">状态：{{ formatStatus(item.status) }} · v{{ item.currentVersion }}</small>
              </RouterLink>
            </div>
            <div v-else class="directory-empty">
              <p class="muted">这一组还没有实际词条，可以从模板或快捷创建入口开始补。</p>
            </div>
          </article>
        </div>

        <div class="panel-heading">
          <div>
            <h2>推荐起步目录</h2>
            <p class="muted">先按固定命名规范起词条，后面搜索和内部链接都会顺很多。</p>
          </div>
        </div>

        <div class="module-categories">
          <article v-for="category in categories" :key="category.title" class="module-card">
            <div class="module-card-head">
              <h3>{{ category.title }}</h3>
              <span class="status-pill">{{ category.badge }}</span>
            </div>
            <p class="muted">{{ category.description }}</p>
            <div class="module-tags">
              <span v-for="sample in category.samples" :key="sample" class="filter-pill filter-pill-soft">
                {{ sample }}
              </span>
            </div>
            <div class="hero-actions">
              <RouterLink class="ghost-button" :to="createLink(category.createTitle)">
                新建此类词条
              </RouterLink>
              <RouterLink class="ghost-button" :to="{ name: 'search', query: { keyword: category.searchKeyword, page: '1' } }">
                浏览相关词条
              </RouterLink>
            </div>
          </article>
        </div>
      </article>

      <aside class="sidebar-stack">
        <section class="paper-card">
          <div class="panel-heading">
            <div>
              <h2>模板入口</h2>
              <p class="muted">想快速录资料时，可以先查看模板，再一键带模板内容进入新建页。</p>
            </div>
            <span class="results-badge">{{ templates.length }}</span>
          </div>

          <div class="quick-links">
            <article v-for="template in templates" :key="template.slug" class="quick-link-card template-link-card">
              <strong>{{ template.title }}</strong>
              <span class="muted">{{ template.description }}</span>
              <div class="hero-actions template-actions">
                <RouterLink class="ghost-button" :to="`/entries/${template.slug}`">
                  查看模板
                </RouterLink>
                <RouterLink class="primary-button" :to="createFromTemplateLink(template)">
                  基于模板创建
                </RouterLink>
              </div>
            </article>
          </div>
        </section>

        <section class="paper-card">
          <div class="panel-heading">
            <div>
              <h2>最近更新</h2>
              <p class="muted">按“动物迷城”关键词拉取近期维护的词条。</p>
            </div>
            <span class="results-badge">{{ recentItems.length }}</span>
          </div>

          <div v-if="loading" class="loading-card">
            <p class="muted">正在加载专题词条...</p>
          </div>
          <p v-else-if="errorMessage" class="error-text">{{ errorMessage }}</p>
          <div v-else-if="recentItems.length" class="quick-links">
            <RouterLink
              v-for="item in recentItems"
              :key="item.id"
              class="quick-link-card"
              :to="`/entries/${item.slug}`"
            >
              <strong>{{ item.title }}</strong>
              <span class="muted">{{ item.summary || '暂无摘要' }}</span>
              <small class="entry-meta">状态：{{ formatStatus(item.status) }} · v{{ item.currentVersion }}</small>
            </RouterLink>
          </div>
          <div v-else class="empty-state">
            <span class="empty-state-mark">GAME</span>
            <div class="empty-state-copy">
              <h3>专题还没有内容</h3>
              <p>可以先从“专题首页”“角色图鉴”“地图总览”这些骨架词条开始搭。</p>
            </div>
          </div>
        </section>

        <section class="paper-card">
          <h2>命名建议</h2>
          <ul class="feature-list compact-list">
            <li>角色词条：`动物迷城/角色/角色名`</li>
            <li>地图词条：`动物迷城/地图/区域名`</li>
            <li>任务词条：`动物迷城/任务/任务名`</li>
            <li>结局词条：`动物迷城/结局/结局名`</li>
            <li>模板词条：`动物迷城/模板/模板名`</li>
          </ul>
        </section>
      </aside>
    </section>
  </section>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { RouterLink, useRouter } from 'vue-router'
import { entryApi } from '../api/entries'
import { useAuthStore } from '../stores/auth'

const router = useRouter()
const authStore = useAuthStore()

authStore.hydrate()

const keyword = ref('动物迷城')
const loading = ref(false)
const errorMessage = ref('')
const recentListData = ref({ items: [] })
const directoryLoading = ref(false)
const directoryErrorMessage = ref('')
const directoryListData = ref({ items: [] })
const selectedBatchPresetKey = ref('character')
const batchInput = ref('狐狸\n老猫\n医务室')
const batchSubmitting = ref(false)
const batchResultMessage = ref('')

const recentItems = computed(() => recentListData.value.items || [])
const directoryEntries = computed(() => directoryListData.value.items || [])

const statusLabels = {
  DRAFT: '草稿',
  PUBLISHED: '已发布',
  PENDING_REVIEW: '待审核',
  ARCHIVED: '已归档'
}

const rootTitles = [
  '动物迷城/专题首页',
  '动物迷城/新手入门',
  '动物迷城/核心机制',
  '动物迷城/角色图鉴',
  '动物迷城/地图总览',
  '动物迷城/任务攻略',
  '动物迷城/结局路线',
  '动物迷城/道具总览',
  '动物迷城/技能总览',
  '动物迷城/阵营关系'
]

const categories = [
  {
    title: '角色图鉴',
    badge: '角色',
    description: '记录角色背景、阵营、属性、技能、可互动关系与关键事件。',
    samples: ['主角', '关键 NPC', '阵营角色', '可交易角色'],
    createTitle: '动物迷城/角色/新角色',
    searchKeyword: '动物迷城/角色'
  },
  {
    title: '地图区域',
    badge: '地图',
    description: '梳理监狱各区域、开放时间、可交互点位和资源用途。',
    samples: ['牢房区', '工坊', '食堂', '医务室'],
    createTitle: '动物迷城/地图/新区域',
    searchKeyword: '动物迷城/地图'
  },
  {
    title: '任务攻略',
    badge: '任务',
    description: '整理主线、支线、触发条件、关键节点和任务分支后果。',
    samples: ['主线', '支线', '阵营任务', '特殊事件'],
    createTitle: '动物迷城/任务/新任务',
    searchKeyword: '动物迷城/任务'
  },
  {
    title: '结局路线',
    badge: '结局',
    description: '拆解不同路线的关键选择、数值要求和错过提示。',
    samples: ['普通结局', '隐藏结局', '阵营结局'],
    createTitle: '动物迷城/结局/新结局',
    searchKeyword: '动物迷城/结局'
  },
  {
    title: '道具总览',
    badge: '道具',
    description: '梳理工具、违禁品、资源和关键剧情道具的用途与获取方式。',
    samples: ['工具', '违禁品', '消耗品', '任务道具'],
    createTitle: '动物迷城/道具/新道具',
    searchKeyword: '动物迷城/道具'
  },
  {
    title: '技能总览',
    badge: '技能',
    description: '整理技能分类、获取方式、成长路径和判定影响。',
    samples: ['基础技能', '特殊技能', '制作技能'],
    createTitle: '动物迷城/技能/新技能',
    searchKeyword: '动物迷城/技能'
  },
  {
    title: '阵营关系',
    badge: '阵营',
    description: '整理囚犯、狱警、商人等阵营的关系网、敌对与合作逻辑。',
    samples: ['囚犯', '狱警', '商人'],
    createTitle: '动物迷城/阵营/新阵营',
    searchKeyword: '动物迷城/阵营'
  }
]

const templates = [
  {
    title: '动物迷城/模板/角色属性模板',
    slug: 'animal-town-template-character-sheet',
    description: '录入角色阵营、属性、技能、关系网和剧情备注。',
    createTitle: '动物迷城/角色/新角色',
    targetPrefix: '动物迷城/角色/',
    targetLabel: '角色分区'
  },
  {
    title: '动物迷城/模板/任务流程模板',
    slug: 'animal-town-template-quest-flow',
    description: '拆任务触发条件、流程节点、失败条件和奖励变化。',
    createTitle: '动物迷城/任务/新任务',
    targetPrefix: '动物迷城/任务/',
    targetLabel: '任务分区'
  },
  {
    title: '动物迷城/模板/地图点位模板',
    slug: 'animal-town-template-map-node',
    description: '记录点位开放时段、交互物件、事件与资源价值。',
    createTitle: '动物迷城/地图/新区域',
    targetPrefix: '动物迷城/地图/',
    targetLabel: '地图分区'
  },
  {
    title: '动物迷城/模板/结局条件模板',
    slug: 'animal-town-template-ending-requirements',
    description: '整理结局达成条件、路线冲突和关键锁死点。',
    createTitle: '动物迷城/结局/新结局',
    targetPrefix: '动物迷城/结局/',
    targetLabel: '结局分区'
  }
]

const batchPresets = [
  {
    key: 'character',
    label: '角色批量创建',
    prefix: '动物迷城/角色/',
    templateSlug: 'animal-town-template-character-sheet',
    templateTitle: '角色属性模板',
    placeholder: '每行一个角色名，例如：\n狐狸\n老猫\n鼹鼠医生',
    description: '适合批量起角色页、NPC 页或势力成员页。'
  },
  {
    key: 'map',
    label: '地图批量创建',
    prefix: '动物迷城/地图/',
    templateSlug: 'animal-town-template-map-node',
    templateTitle: '地图点位模板',
    placeholder: '每行一个区域名，例如：\n医务室\n仓库\n澡堂',
    description: '适合先搭出一组点位页，再逐个补互动、物资和事件。'
  },
  {
    key: 'quest',
    label: '任务批量创建',
    prefix: '动物迷城/任务/',
    templateSlug: 'animal-town-template-quest-flow',
    templateTitle: '任务流程模板',
    placeholder: '每行一个任务名，例如：\n第一次越狱准备\n黑市交易\n狱警巡逻事件',
    description: '适合批量拆主线和支线节点。'
  },
  {
    key: 'ending',
    label: '结局批量创建',
    prefix: '动物迷城/结局/',
    templateSlug: 'animal-town-template-ending-requirements',
    templateTitle: '结局条件模板',
    placeholder: '每行一个结局名，例如：\n成功越狱\n狱中同盟路线\n黑市商人结局',
    description: '适合先把结局树的节点全部占位出来。'
  }
]

const directorySections = computed(() => {
  const entries = directoryEntries.value

  return [
    {
      key: 'root',
      title: '基础目录',
      description: '专题入口、核心总览和系统总览会优先归到这里。',
      items: sortByTitle(entries.filter((entry) => rootTitles.includes(entry.title))),
      createTitle: '动物迷城/专题/新目录词条',
      searchKeyword: '动物迷城/专题',
      seedHint: '专题首页或系统总览'
    },
    {
      key: 'character',
      title: '角色分区',
      description: '角色、主角、关键 NPC 和角色相关资料。',
      items: sortByTitle(entries.filter((entry) => entry.title.startsWith('动物迷城/角色/'))),
      createTitle: '动物迷城/角色/新角色',
      searchKeyword: '动物迷城/角色',
      seedHint: '角色/新角色'
    },
    {
      key: 'map',
      title: '地图分区',
      description: '地图区域、点位和探索相关内容。',
      items: sortByTitle(entries.filter((entry) => entry.title.startsWith('动物迷城/地图/'))),
      createTitle: '动物迷城/地图/新区域',
      searchKeyword: '动物迷城/地图',
      seedHint: '地图/新区域'
    },
    {
      key: 'quest',
      title: '任务分区',
      description: '主线、支线和任务节点。',
      items: sortByTitle(entries.filter((entry) => entry.title.startsWith('动物迷城/任务/'))),
      createTitle: '动物迷城/任务/新任务',
      searchKeyword: '动物迷城/任务',
      seedHint: '任务/新任务'
    },
    {
      key: 'ending',
      title: '结局分区',
      description: '结局路线和后续的结局细分页。',
      items: sortByTitle(entries.filter((entry) => entry.title.startsWith('动物迷城/结局/'))),
      createTitle: '动物迷城/结局/新结局',
      searchKeyword: '动物迷城/结局',
      seedHint: '结局/新结局'
    },
    {
      key: 'item',
      title: '道具分区',
      description: '工具、违禁品、资源和后续道具资料。',
      items: sortByTitle(entries.filter((entry) => entry.title.startsWith('动物迷城/道具/'))),
      createTitle: '动物迷城/道具/新道具',
      searchKeyword: '动物迷城/道具',
      seedHint: '道具/新道具'
    },
    {
      key: 'skill',
      title: '技能分区',
      description: '基础技能、特殊技能、制作技能等。',
      items: sortByTitle(entries.filter((entry) => entry.title.startsWith('动物迷城/技能/'))),
      createTitle: '动物迷城/技能/新技能',
      searchKeyword: '动物迷城/技能',
      seedHint: '技能/新技能'
    },
    {
      key: 'faction',
      title: '阵营分区',
      description: '囚犯、狱警、商人与后续阵营资料。',
      items: sortByTitle(entries.filter((entry) => entry.title.startsWith('动物迷城/阵营/'))),
      createTitle: '动物迷城/阵营/新阵营',
      searchKeyword: '动物迷城/阵营',
      seedHint: '阵营/新阵营'
    },
    {
      key: 'template',
      title: '模板分区',
      description: '可复用的资料录入模板。',
      items: sortByTitle(entries.filter((entry) => entry.title.startsWith('动物迷城/模板/'))),
      createTitle: '动物迷城/模板/新模板',
      searchKeyword: '动物迷城/模板',
      seedHint: '模板/新模板'
    }
  ]
})

const populatedSectionCount = computed(() => {
  return directorySections.value.filter((section) => section.items.length > 0).length
})

const publishedCount = computed(() => {
  return directoryEntries.value.filter((entry) => entry.status === 'PUBLISHED').length
})

const templateCount = computed(() => {
  return directoryEntries.value.filter((entry) => entry.title.startsWith('动物迷城/模板/')).length
})

const sectionProgressItems = computed(() => {
  return directorySections.value
    .filter((section) => section.key !== 'template')
    .map((section) => ({
      ...section,
      count: section.items.length,
      empty: section.items.length === 0
    }))
})

const templateCoverageItems = computed(() => {
  return templates.map((template) => {
    const matchCount = directoryEntries.value.filter((entry) => entry.title.startsWith(template.targetPrefix)).length
    return {
      ...template,
      matchCount,
      covered: matchCount > 0
    }
  })
})

const selectedBatchPreset = computed(() => {
  return batchPresets.find((preset) => preset.key === selectedBatchPresetKey.value) || batchPresets[0]
})

const batchNames = computed(() => {
  const values = batchInput.value
    .split(/\r?\n|,|，|;|；/)
    .map((item) => item.trim())
    .filter(Boolean)

  return [...new Set(values)]
})

const batchPreviewItems = computed(() => {
  return batchNames.value.map((name) => {
    const title = `${selectedBatchPreset.value.prefix}${name}`
    return {
      title,
      templateTitle: selectedBatchPreset.value.templateTitle,
      slugPreview: toSlugPreview(title),
      route: {
        name: 'entry-create',
        query: {
          title,
          templateSlug: selectedBatchPreset.value.templateSlug
        }
      }
    }
  })
})

const todoItems = computed(() => {
  return directoryEntries.value
    .map((entry) => {
      const summary = entry.summary || ''
      const isTemplate = entry.title.startsWith('动物迷城/模板/')
      const isSkeleton = summary.includes('骨架')
      const isTemplateSummary = summary.includes('模板')
      const missingSummary = !summary.trim()

      let score = 0
      let reason = ''

      if (isSkeleton) {
        score += 3
        reason = '这是骨架词条，建议优先补正文和内部链接说明。'
      } else if (isTemplateSummary || isTemplate) {
        score += 2
        reason = '这是模板页，适合补字段说明或复制生成正式词条。'
      } else if (missingSummary) {
        score += 1
        reason = '当前缺少摘要，可以先补一段简短说明，方便搜索和列表展示。'
      }

      return {
        ...entry,
        score,
        reason,
        level: score >= 3 ? 'high' : 'normal'
      }
    })
    .filter((entry) => entry.score > 0)
    .sort((left, right) => right.score - left.score || left.title.localeCompare(right.title, 'zh-Hans-CN'))
    .slice(0, 10)
})

const statCards = computed(() => [
  {
    label: '专题总词条',
    value: directoryEntries.value.length,
    hint: '当前已自动纳入目录的动物迷城词条数量'
  },
  {
    label: '已发布词条',
    value: publishedCount.value,
    hint: '状态为已发布的词条数量'
  },
  {
    label: '已覆盖分区',
    value: `${populatedSectionCount.value}/${directorySections.value.length}`,
    hint: '已经有内容的分区数量'
  },
  {
    label: '模板页数量',
    value: templateCount.value,
    hint: '可直接复用的专题模板数量'
  },
  {
    label: '待完善项',
    value: todoItems.value.length,
    hint: '根据骨架和模板自动识别出的优先补充内容'
  }
])

async function loadRecentEntries() {
  loading.value = true
  errorMessage.value = ''

  try {
    recentListData.value = await entryApi.list({
      keyword: '动物迷城',
      page: 1,
      pageSize: 6,
      sortBy: 'updatedAt',
      sortOrder: 'desc'
    })
  } catch (error) {
    errorMessage.value = error.message
  } finally {
    loading.value = false
  }
}

async function loadDirectoryEntries() {
  directoryLoading.value = true
  directoryErrorMessage.value = ''

  try {
    directoryListData.value = await entryApi.list({
      keyword: '动物迷城/',
      page: 1,
      pageSize: 120,
      sortBy: 'title',
      sortOrder: 'asc'
    })
  } catch (error) {
    directoryErrorMessage.value = error.message
  } finally {
    directoryLoading.value = false
  }
}

async function submitBatchCreate() {
  if (!batchPreviewItems.value.length) {
    return
  }

  if (!authStore.isAuthenticated) {
    router.push({
      name: 'login',
      query: { redirect: '/games/animal-town' }
    })
    return
  }

  batchSubmitting.value = true
  batchResultMessage.value = ''

  try {
    const payload = {
      templateSlug: selectedBatchPreset.value.templateSlug,
      status: 'DRAFT',
      items: batchPreviewItems.value.map((item) => ({
        title: item.title,
        slug: item.slugPreview
      }))
    }

    const result = await entryApi.batchCreate(authStore.accessToken, payload)
    batchResultMessage.value = `批量创建完成：成功 ${result.createdCount} 条，跳过 ${result.skippedCount} 条。`
    await Promise.all([loadRecentEntries(), loadDirectoryEntries()])
  } finally {
    batchSubmitting.value = false
  }
}

function fillBatchExample() {
  batchInput.value = selectedBatchPreset.value.placeholder
    .split('\n')
    .slice(1)
    .join('\n')
}

function sortByTitle(items) {
  return [...items].sort((left, right) => left.title.localeCompare(right.title, 'zh-Hans-CN'))
}

function toSlugPreview(title) {
  return title
    .trim()
    .toLowerCase()
    .replaceAll('/', '-')
    .replaceAll('\\', '-')
    .replaceAll(' ', '-')
}

function createLink(title) {
  return {
    name: 'entry-create',
    query: { title }
  }
}

function createFromTemplateLink(template) {
  return {
    name: 'entry-create',
    query: {
      title: template.createTitle,
      templateSlug: template.slug
    }
  }
}

function submitSearch() {
  router.push({
    name: 'search',
    query: keyword.value ? { keyword: keyword.value, page: '1' } : {}
  })
}

function formatStatus(status) {
  return statusLabels[status] || status
}

onMounted(() => {
  loadRecentEntries()
  loadDirectoryEntries()
})
</script>
