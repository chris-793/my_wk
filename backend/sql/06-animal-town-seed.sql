-- 说明：
-- 1. 这个脚本不会新建表，只会往现有的 wiki 表里写入“动物迷城”专题词条。
-- 2. 请先执行 00-init-all.sql，并确保 app_user 中至少已有一个用户。
-- 3. PostgreSQL 客户端对 DO $$ ... $$; 通常会显示 “Affected rows: 0”，这不代表执行失败。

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

    create temporary table tmp_animal_town_seed (
        title           varchar(200),
        slug            varchar(200),
        summary         varchar(500),
        content_markdown text,
        content_html    text
    ) on commit drop;

    insert into tmp_animal_town_seed (title, slug, summary, content_markdown, content_html)
    values
    (
        '动物迷城/专题首页',
        'animal-town-index',
        '动物迷城专题初始化骨架',
        $markdown$
# 动物迷城/专题首页

欢迎来到动物迷城 Wiki。

建议先从以下词条开始搭建：
- [[动物迷城/新手入门]]
- [[动物迷城/核心机制]]
- [[动物迷城/角色图鉴]]
- [[动物迷城/地图总览]]
- [[动物迷城/任务攻略]]
- [[动物迷城/结局路线]]

后续可以继续向下拆分为：
- [[动物迷城/角色/角色名]]
- [[动物迷城/地图/区域名]]
- [[动物迷城/任务/任务名]]
- [[动物迷城/结局/结局名]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/专题首页

欢迎来到动物迷城 Wiki。

建议先从以下词条开始搭建：
- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>

后续可以继续向下拆分为：
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E8%A7%92%E8%89%B2%2F%E8%A7%92%E8%89%B2%E5%90%8D" data-router-link="true">动物迷城/角色/角色名</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E5%9C%B0%E5%9B%BE%2F%E5%8C%BA%E5%9F%9F%E5%90%8D" data-router-link="true">动物迷城/地图/区域名</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E4%BB%BB%E5%8A%A1%2F%E4%BB%BB%E5%8A%A1%E5%90%8D" data-router-link="true">动物迷城/任务/任务名</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E7%BB%93%E5%B1%80%2F%E7%BB%93%E5%B1%80%E5%90%8D" data-router-link="true">动物迷城/结局/结局名</a></pre>
$html$
    ),
    (
        '动物迷城/新手入门',
        'animal-town-beginner-guide',
        '动物迷城新手入门模板',
        $markdown$
# 动物迷城/新手入门

## 建议补充
- 游戏核心目标
- 开局推荐路线
- 资源获取优先级
- 前三天重要节点

延伸阅读：
- [[动物迷城/专题首页]]
- [[动物迷城/核心机制]]
- [[动物迷城/地图总览]]
- [[动物迷城/任务攻略]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/新手入门

## 建议补充
- 游戏核心目标
- 开局推荐路线
- 资源获取优先级
- 前三天重要节点

延伸阅读：
- <a class="wiki-link" href="/entries/animal-town-index" data-router-link="true">动物迷城/专题首页</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a></pre>
$html$
    ),
    (
        '动物迷城/核心机制',
        'animal-town-mechanics',
        '动物迷城核心机制模板',
        $markdown$
# 动物迷城/核心机制

## 建议补充
- 时间推进与日程
- 数值属性与判定
- 阵营/关系系统
- 潜行、战斗或越狱相关机制

关联词条：
- [[动物迷城/专题首页]]
- [[动物迷城/新手入门]]
- [[动物迷城/角色图鉴]]
- [[动物迷城/任务攻略]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/核心机制

## 建议补充
- 时间推进与日程
- 数值属性与判定
- 阵营/关系系统
- 潜行、战斗或越狱相关机制

关联词条：
- <a class="wiki-link" href="/entries/animal-town-index" data-router-link="true">动物迷城/专题首页</a>
- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a></pre>
$html$
    ),
    (
        '动物迷城/角色图鉴',
        'animal-town-characters',
        '动物迷城角色图鉴模板',
        $markdown$
# 动物迷城/角色图鉴

## 建议补充
- 角色名单
- 阵营与关系
- 关键剧情节点
- 可交易/可招募/可攻略信息

推荐继续拆分：
- [[动物迷城/角色/主角]]
- [[动物迷城/角色/关键 NPC]]

关联词条：
- [[动物迷城/专题首页]]
- [[动物迷城/新手入门]]
- [[动物迷城/任务攻略]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/角色图鉴

## 建议补充
- 角色名单
- 阵营与关系
- 关键剧情节点
- 可交易/可招募/可攻略信息

推荐继续拆分：
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E8%A7%92%E8%89%B2%2F%E4%B8%BB%E8%A7%92" data-router-link="true">动物迷城/角色/主角</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E8%A7%92%E8%89%B2%2F%E5%85%B3%E9%94%AE%20NPC" data-router-link="true">动物迷城/角色/关键 NPC</a>

关联词条：
- <a class="wiki-link" href="/entries/animal-town-index" data-router-link="true">动物迷城/专题首页</a>
- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a></pre>
$html$
    ),
    (
        '动物迷城/地图总览',
        'animal-town-maps',
        '动物迷城地图总览模板',
        $markdown$
# 动物迷城/地图总览

## 建议补充
- 区域分布
- 开放时间
- 特殊交互点
- 资源与事件刷新点

推荐继续拆分：
- [[动物迷城/地图/牢房区]]
- [[动物迷城/地图/工坊]]

关联词条：
- [[动物迷城/专题首页]]
- [[动物迷城/新手入门]]
- [[动物迷城/任务攻略]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/地图总览

## 建议补充
- 区域分布
- 开放时间
- 特殊交互点
- 资源与事件刷新点

推荐继续拆分：
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E5%9C%B0%E5%9B%BE%2F%E7%89%A2%E6%88%BF%E5%8C%BA" data-router-link="true">动物迷城/地图/牢房区</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E5%9C%B0%E5%9B%BE%2F%E5%B7%A5%E5%9D%8A" data-router-link="true">动物迷城/地图/工坊</a>

关联词条：
- <a class="wiki-link" href="/entries/animal-town-index" data-router-link="true">动物迷城/专题首页</a>
- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a></pre>
$html$
    ),
    (
        '动物迷城/任务攻略',
        'animal-town-quests',
        '动物迷城任务攻略模板',
        $markdown$
# 动物迷城/任务攻略

## 建议补充
- 主线流程
- 重要支线
- 任务触发条件
- 失败/错过点提醒

推荐继续拆分：
- [[动物迷城/任务/主线]]
- [[动物迷城/任务/支线]]

关联词条：
- [[动物迷城/专题首页]]
- [[动物迷城/角色图鉴]]
- [[动物迷城/地图总览]]
- [[动物迷城/结局路线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/任务攻略

## 建议补充
- 主线流程
- 重要支线
- 任务触发条件
- 失败/错过点提醒

推荐继续拆分：
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E4%BB%BB%E5%8A%A1%2F%E4%B8%BB%E7%BA%BF" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E4%BB%BB%E5%8A%A1%2F%E6%94%AF%E7%BA%BF" data-router-link="true">动物迷城/任务/支线</a>

关联词条：
- <a class="wiki-link" href="/entries/animal-town-index" data-router-link="true">动物迷城/专题首页</a>
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a></pre>
$html$
    ),
    (
        '动物迷城/结局路线',
        'animal-town-endings',
        '动物迷城结局路线模板',
        $markdown$
# 动物迷城/结局路线

## 建议补充
- 结局分类
- 达成条件
- 关键选择点
- 路线冲突与锁死条件

关联词条：
- [[动物迷城/专题首页]]
- [[动物迷城/任务攻略]]
- [[动物迷城/核心机制]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/结局路线

## 建议补充
- 结局分类
- 达成条件
- 关键选择点
- 路线冲突与锁死条件

关联词条：
- <a class="wiki-link" href="/entries/animal-town-index" data-router-link="true">动物迷城/专题首页</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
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
    from tmp_animal_town_seed seed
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
    from tmp_animal_town_seed seed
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
    where e.slug in (select slug from tmp_animal_town_seed)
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
    from tmp_animal_town_seed seed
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

    create temporary table tmp_animal_town_links (
        entry_slug       varchar(200),
        linked_title     varchar(200)
    ) on commit drop;

    insert into tmp_animal_town_links (entry_slug, linked_title)
    values
        ('animal-town-index', '动物迷城/新手入门'),
        ('animal-town-index', '动物迷城/核心机制'),
        ('animal-town-index', '动物迷城/角色图鉴'),
        ('animal-town-index', '动物迷城/地图总览'),
        ('animal-town-index', '动物迷城/任务攻略'),
        ('animal-town-index', '动物迷城/结局路线'),
        ('animal-town-beginner-guide', '动物迷城/专题首页'),
        ('animal-town-beginner-guide', '动物迷城/核心机制'),
        ('animal-town-beginner-guide', '动物迷城/地图总览'),
        ('animal-town-beginner-guide', '动物迷城/任务攻略'),
        ('animal-town-mechanics', '动物迷城/专题首页'),
        ('animal-town-mechanics', '动物迷城/新手入门'),
        ('animal-town-mechanics', '动物迷城/角色图鉴'),
        ('animal-town-mechanics', '动物迷城/任务攻略'),
        ('animal-town-characters', '动物迷城/专题首页'),
        ('animal-town-characters', '动物迷城/新手入门'),
        ('animal-town-characters', '动物迷城/任务攻略'),
        ('animal-town-maps', '动物迷城/专题首页'),
        ('animal-town-maps', '动物迷城/新手入门'),
        ('animal-town-maps', '动物迷城/任务攻略'),
        ('animal-town-quests', '动物迷城/专题首页'),
        ('animal-town-quests', '动物迷城/角色图鉴'),
        ('animal-town-quests', '动物迷城/地图总览'),
        ('animal-town-quests', '动物迷城/结局路线'),
        ('animal-town-endings', '动物迷城/专题首页'),
        ('animal-town-endings', '动物迷城/任务攻略'),
        ('animal-town-endings', '动物迷城/核心机制');

    insert into entry_link (
        entry_id,
        linked_entry_title,
        linked_entry_id,
        created_at
    )
    select
        source_entry.id,
        seed_link.linked_title,
        target_entry.id,
        current_timestamp
    from tmp_animal_town_links seed_link
    join entry source_entry on source_entry.slug = seed_link.entry_slug
    left join entry target_entry
      on target_entry.title = seed_link.linked_title
     and target_entry.deleted_at is null
    where not exists (
        select 1
        from entry_link link_row
        where link_row.entry_id = source_entry.id
          and link_row.linked_entry_title = seed_link.linked_title
    );
end $$;

select
    id,
    title,
    slug,
    status,
    current_version_id
from entry
where slug like 'animal-town%'
order by slug;
