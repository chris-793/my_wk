-- 说明：
-- 1. 这个脚本用于补充“动物迷城”专题的第二层骨架词条。
-- 2. 请先执行 06-animal-town-seed.sql，再执行本脚本。
-- 3. 执行完成后，会顺手刷新部分父级目录页的 content_html，使原本的占位内部链接变成真实可跳转链接。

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

    create temporary table tmp_animal_town_sub_seed (
        title             varchar(200),
        slug              varchar(200),
        summary           varchar(500),
        content_markdown  text,
        content_html      text
    ) on commit drop;

    insert into tmp_animal_town_sub_seed (title, slug, summary, content_markdown, content_html)
    values
    (
        '动物迷城/角色/主角',
        'animal-town-character-protagonist',
        '动物迷城主角模板',
        $markdown$
# 动物迷城/角色/主角

## 建议补充
- 基础设定
- 初始属性
- 可用技能
- 开局优势与限制

关联词条：
- [[动物迷城/角色图鉴]]
- [[动物迷城/新手入门]]
- [[动物迷城/核心机制]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/角色/主角

## 建议补充
- 基础设定
- 初始属性
- 可用技能
- 开局优势与限制

关联词条：
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a></pre>
$html$
    ),
    (
        '动物迷城/角色/关键 NPC',
        'animal-town-character-key-npc',
        '动物迷城关键 NPC 模板',
        $markdown$
# 动物迷城/角色/关键 NPC

## 建议补充
- 角色定位
- 出现地点
- 触发条件
- 关键剧情与可交易信息

关联词条：
- [[动物迷城/角色图鉴]]
- [[动物迷城/任务攻略]]
- [[动物迷城/地图总览]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/角色/关键 NPC

## 建议补充
- 角色定位
- 出现地点
- 触发条件
- 关键剧情与可交易信息

关联词条：
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a></pre>
$html$
    ),
    (
        '动物迷城/地图/牢房区',
        'animal-town-map-cell-block',
        '动物迷城牢房区模板',
        $markdown$
# 动物迷城/地图/牢房区

## 建议补充
- 开放时段
- 常驻角色
- 可交互物件
- 关键事件与巡逻规律

关联词条：
- [[动物迷城/地图总览]]
- [[动物迷城/任务攻略]]
- [[动物迷城/新手入门]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/地图/牢房区

## 建议补充
- 开放时段
- 常驻角色
- 可交互物件
- 关键事件与巡逻规律

关联词条：
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a></pre>
$html$
    ),
    (
        '动物迷城/地图/工坊',
        'animal-town-map-workshop',
        '动物迷城工坊模板',
        $markdown$
# 动物迷城/地图/工坊

## 建议补充
- 功能说明
- 材料获取与制作
- 技能需求
- 相关任务

关联词条：
- [[动物迷城/地图总览]]
- [[动物迷城/核心机制]]
- [[动物迷城/任务攻略]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/地图/工坊

## 建议补充
- 功能说明
- 材料获取与制作
- 技能需求
- 相关任务

关联词条：
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a></pre>
$html$
    ),
    (
        '动物迷城/任务/主线',
        'animal-town-quest-mainline',
        '动物迷城主线任务模板',
        $markdown$
# 动物迷城/任务/主线

## 建议补充
- 主线阶段划分
- 必做节点
- 关键选择
- 失败后果

关联词条：
- [[动物迷城/任务攻略]]
- [[动物迷城/结局路线]]
- [[动物迷城/核心机制]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/任务/主线

## 建议补充
- 主线阶段划分
- 必做节点
- 关键选择
- 失败后果

关联词条：
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a></pre>
$html$
    ),
    (
        '动物迷城/任务/支线',
        'animal-town-quest-sidequests',
        '动物迷城支线任务模板',
        $markdown$
# 动物迷城/任务/支线

## 建议补充
- 支线列表
- 触发条件
- 奖励内容
- 可错过节点

关联词条：
- [[动物迷城/任务攻略]]
- [[动物迷城/角色图鉴]]
- [[动物迷城/地图总览]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/任务/支线

## 建议补充
- 支线列表
- 触发条件
- 奖励内容
- 可错过节点

关联词条：
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a></pre>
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
    from tmp_animal_town_sub_seed seed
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
    from tmp_animal_town_sub_seed seed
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
    where e.slug in (select slug from tmp_animal_town_sub_seed)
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
    from tmp_animal_town_sub_seed seed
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
            ('animal-town-characters', '动物迷城/角色/主角'),
            ('animal-town-characters', '动物迷城/角色/关键 NPC'),
            ('animal-town-maps', '动物迷城/地图/牢房区'),
            ('animal-town-maps', '动物迷城/地图/工坊'),
            ('animal-town-quests', '动物迷城/任务/主线'),
            ('animal-town-quests', '动物迷城/任务/支线'),
            ('animal-town-character-protagonist', '动物迷城/角色图鉴'),
            ('animal-town-character-protagonist', '动物迷城/新手入门'),
            ('animal-town-character-protagonist', '动物迷城/核心机制'),
            ('animal-town-character-key-npc', '动物迷城/角色图鉴'),
            ('animal-town-character-key-npc', '动物迷城/任务攻略'),
            ('animal-town-character-key-npc', '动物迷城/地图总览'),
            ('animal-town-map-cell-block', '动物迷城/地图总览'),
            ('animal-town-map-cell-block', '动物迷城/任务攻略'),
            ('animal-town-map-cell-block', '动物迷城/新手入门'),
            ('animal-town-map-workshop', '动物迷城/地图总览'),
            ('animal-town-map-workshop', '动物迷城/核心机制'),
            ('animal-town-map-workshop', '动物迷城/任务攻略'),
            ('animal-town-quest-mainline', '动物迷城/任务攻略'),
            ('animal-town-quest-mainline', '动物迷城/结局路线'),
            ('animal-town-quest-mainline', '动物迷城/核心机制'),
            ('animal-town-quest-sidequests', '动物迷城/任务攻略'),
            ('animal-town-quest-sidequests', '动物迷城/角色图鉴'),
            ('animal-town-quest-sidequests', '动物迷城/地图总览')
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

    update entry_version
    set content_html = $html$
<pre class="wiki-rendered"># 动物迷城/角色图鉴

## 建议补充
- 角色名单
- 阵营与关系
- 关键剧情节点
- 可交易/可招募/可攻略信息

推荐继续拆分：
- <a class="wiki-link" href="/entries/animal-town-character-protagonist" data-router-link="true">动物迷城/角色/主角</a>
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a>

关联词条：
- <a class="wiki-link" href="/entries/animal-town-index" data-router-link="true">动物迷城/专题首页</a>
- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a></pre>
$html$
    where entry_id = (select id from entry where slug = 'animal-town-characters');

    update entry_version
    set content_html = $html$
<pre class="wiki-rendered"># 动物迷城/地图总览

## 建议补充
- 区域分布
- 开放时间
- 特殊交互点
- 资源与事件刷新点

推荐继续拆分：
- <a class="wiki-link" href="/entries/animal-town-map-cell-block" data-router-link="true">动物迷城/地图/牢房区</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>

关联词条：
- <a class="wiki-link" href="/entries/animal-town-index" data-router-link="true">动物迷城/专题首页</a>
- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a></pre>
$html$
    where entry_id = (select id from entry where slug = 'animal-town-maps');

    update entry_version
    set content_html = $html$
<pre class="wiki-rendered"># 动物迷城/任务攻略

## 建议补充
- 主线流程
- 重要支线
- 任务触发条件
- 失败/错过点提醒

推荐继续拆分：
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a>

关联词条：
- <a class="wiki-link" href="/entries/animal-town-index" data-router-link="true">动物迷城/专题首页</a>
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a></pre>
$html$
    where entry_id = (select id from entry where slug = 'animal-town-quests');
end $$;

select
    id,
    title,
    slug,
    status,
    current_version_id
from entry
where slug in (
    'animal-town-character-protagonist',
    'animal-town-character-key-npc',
    'animal-town-map-cell-block',
    'animal-town-map-workshop',
    'animal-town-quest-mainline',
    'animal-town-quest-sidequests'
)
order by slug;
