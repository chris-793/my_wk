-- 说明：
-- 1. 这个脚本用于补充“动物迷城”专题的资料模板页。
-- 2. 请先执行 06-animal-town-seed.sql，如已执行 07-animal-town-subpages-seed.sql 效果更完整。
-- 3. 这些模板页适合复制结构后继续扩展为正式词条。

do $$
declare
    v_creator_id bigint;
begin
    select coalesce(
        (select id from app_user where username = 'admin' order by id limit 1),
        (select id from app_user order by id limit 1)
    )
    into v_creator_id;

    if v_creator_id is null then
        raise exception 'No app_user found. Please run 05-admin-seed.sql or create a user first.';
    end if;

    create temporary table tmp_animal_town_template_seed (
        title             varchar(200),
        slug              varchar(200),
        summary           varchar(500),
        content_markdown  text,
        content_html      text
    ) on commit drop;

    insert into tmp_animal_town_template_seed (title, slug, summary, content_markdown, content_html)
    values
    (
        '动物迷城/模板/角色属性模板',
        'animal-town-template-character-sheet',
        '动物迷城角色属性录入模板',
        $markdown$
# 动物迷城/模板/角色属性模板

## 基础信息
- 角色名称：
- 阵营：
- 初次登场地点：
- 可互动阶段：

## 属性与能力
- 体能：
- 智力：
- 社交：
- 特殊技能：

## 行为与关系
- 日常行动路线：
- 关系网：
- 喜好/禁忌：

## 剧情备注
- 主线关联：
- 支线关联：
- 可解锁事件：

关联词条：
- [[动物迷城/角色图鉴]]
- [[动物迷城/角色/主角]]
- [[动物迷城/角色/关键 NPC]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/模板/角色属性模板

## 基础信息
- 角色名称：
- 阵营：
- 初次登场地点：
- 可互动阶段：

## 属性与能力
- 体能：
- 智力：
- 社交：
- 特殊技能：

## 行为与关系
- 日常行动路线：
- 关系网：
- 喜好/禁忌：

## 剧情备注
- 主线关联：
- 支线关联：
- 可解锁事件：

关联词条：
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-character-protagonist" data-router-link="true">动物迷城/角色/主角</a>
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a></pre>
$html$
    ),
    (
        '动物迷城/模板/任务流程模板',
        'animal-town-template-quest-flow',
        '动物迷城任务流程录入模板',
        $markdown$
# 动物迷城/模板/任务流程模板

## 任务信息
- 任务名称：
- 类型：主线 / 支线 / 阵营
- 触发条件：
- 推荐时段：

## 流程拆解
1. 接取任务
2. 关键节点
3. 可选分支
4. 结算结果

## 风险提示
- 容易错过的节点：
- 失败条件：
- 奖励变化：

关联词条：
- [[动物迷城/任务攻略]]
- [[动物迷城/任务/主线]]
- [[动物迷城/任务/支线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/模板/任务流程模板

## 任务信息
- 任务名称：
- 类型：主线 / 支线 / 阵营
- 触发条件：
- 推荐时段：

## 流程拆解
1. 接取任务
2. 关键节点
3. 可选分支
4. 结算结果

## 风险提示
- 容易错过的节点：
- 失败条件：
- 奖励变化：

关联词条：
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a></pre>
$html$
    ),
    (
        '动物迷城/模板/地图点位模板',
        'animal-town-template-map-node',
        '动物迷城地图点位录入模板',
        $markdown$
# 动物迷城/模板/地图点位模板

## 点位信息
- 区域名称：
- 开放时间：
- 进入条件：
- 危险等级：

## 可交互内容
- 角色：
- 道具：
- 事件：
- 巡逻/刷新规律：

## 用途说明
- 主线用途：
- 支线用途：
- 资源价值：

关联词条：
- [[动物迷城/地图总览]]
- [[动物迷城/地图/牢房区]]
- [[动物迷城/地图/工坊]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/模板/地图点位模板

## 点位信息
- 区域名称：
- 开放时间：
- 进入条件：
- 危险等级：

## 可交互内容
- 角色：
- 道具：
- 事件：
- 巡逻/刷新规律：

## 用途说明
- 主线用途：
- 支线用途：
- 资源价值：

关联词条：
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-map-cell-block" data-router-link="true">动物迷城/地图/牢房区</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a></pre>
$html$
    ),
    (
        '动物迷城/模板/结局条件模板',
        'animal-town-template-ending-requirements',
        '动物迷城结局条件整理模板',
        $markdown$
# 动物迷城/模板/结局条件模板

## 结局信息
- 结局名称：
- 分类：普通 / 隐藏 / 阵营
- 达成难度：

## 触发条件
- 核心任务要求：
- 属性要求：
- 关系要求：
- 时间限制：

## 路线冲突
- 与哪些结局互斥：
- 关键锁死点：
- 可补救节点：

关联词条：
- [[动物迷城/结局路线]]
- [[动物迷城/任务/主线]]
- [[动物迷城/核心机制]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/模板/结局条件模板

## 结局信息
- 结局名称：
- 分类：普通 / 隐藏 / 阵营
- 达成难度：

## 触发条件
- 核心任务要求：
- 属性要求：
- 关系要求：
- 时间限制：

## 路线冲突
- 与哪些结局互斥：
- 关键锁死点：
- 可补救节点：

关联词条：
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a></pre>
$html$
    );

    insert into entry (
        title,
        slug,
        status,
        creator_id,
        created_at,
        updated_at
    )
    select
        seed.title,
        seed.slug,
        'PUBLISHED',
        v_creator_id,
        current_timestamp,
        current_timestamp
    from tmp_animal_town_template_seed seed
    on conflict (slug) do nothing;

    insert into entry_version (
        entry_id,
        version_no,
        title_snapshot,
        content_markdown,
        content_html,
        summary,
        diff_json,
        editor_id,
        is_rollback,
        created_at
    )
    select
        e.id,
        1,
        seed.title,
        seed.content_markdown,
        seed.content_html,
        seed.summary,
        jsonb_build_object(
            'titleChanged', true,
            'addedLines', 0,
            'removedLines', 0,
            'unchangedLines', 0
        ),
        v_creator_id,
        false,
        current_timestamp
    from tmp_animal_town_template_seed seed
    join entry e on e.slug = seed.slug
    where not exists (
        select 1
        from entry_version version
        where version.entry_id = e.id
          and version.version_no = 1
    );

    update entry e
    set current_version_id = version.id
    from entry_version version
    where e.slug in (select slug from tmp_animal_town_template_seed)
      and version.entry_id = e.id
      and version.version_no = 1
      and e.current_version_id is null;

    insert into entry_audit_log (
        entry_id,
        version_id,
        action,
        operator_id,
        remark,
        created_at
    )
    select
        e.id,
        version.id,
        'CREATE',
        v_creator_id,
        seed.summary,
        current_timestamp
    from tmp_animal_town_template_seed seed
    join entry e on e.slug = seed.slug
    join entry_version version
      on version.entry_id = e.id
     and version.version_no = 1
    where not exists (
        select 1
        from entry_audit_log log
        where log.entry_id = e.id
          and log.version_id = version.id
          and log.action = 'CREATE'
    );

    insert into entry_link (
        entry_id,
        linked_entry_title,
        linked_entry_id,
        created_at
    )
    select
        source_entry.id,
        linked.title,
        target_entry.id,
        current_timestamp
    from (
        values
            ('animal-town-template-character-sheet', '动物迷城/角色图鉴'),
            ('animal-town-template-character-sheet', '动物迷城/角色/主角'),
            ('animal-town-template-character-sheet', '动物迷城/角色/关键 NPC'),
            ('animal-town-template-quest-flow', '动物迷城/任务攻略'),
            ('animal-town-template-quest-flow', '动物迷城/任务/主线'),
            ('animal-town-template-quest-flow', '动物迷城/任务/支线'),
            ('animal-town-template-map-node', '动物迷城/地图总览'),
            ('animal-town-template-map-node', '动物迷城/地图/牢房区'),
            ('animal-town-template-map-node', '动物迷城/地图/工坊'),
            ('animal-town-template-ending-requirements', '动物迷城/结局路线'),
            ('animal-town-template-ending-requirements', '动物迷城/任务/主线'),
            ('animal-town-template-ending-requirements', '动物迷城/核心机制')
    ) as linked(entry_slug, title)
    join entry source_entry on source_entry.slug = linked.entry_slug
    left join entry target_entry
      on target_entry.title = linked.title
     and target_entry.deleted_at is null
    where not exists (
        select 1
        from entry_link link_row
        where link_row.entry_id = source_entry.id
          and link_row.linked_entry_title = linked.title
    );
end $$;

select
    id,
    title,
    slug,
    status,
    current_version_id
from entry
where slug in (
    'animal-town-template-character-sheet',
    'animal-town-template-quest-flow',
    'animal-town-template-map-node',
    'animal-town-template-ending-requirements'
)
order by slug;
