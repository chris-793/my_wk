-- 说明：
-- 1. 这个脚本用于补充“动物迷城”专题中的道具、技能、阵营三类骨架词条。
-- 2. 请先执行 06-animal-town-seed.sql。
-- 3. 如果已经执行 07 / 08，本脚本会把专题首页补齐为更完整的目录入口。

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

    create temporary table tmp_animal_town_system_seed (
        title             varchar(200),
        slug              varchar(200),
        summary           varchar(500),
        content_markdown  text,
        content_html      text
    ) on commit drop;

    insert into tmp_animal_town_system_seed (title, slug, summary, content_markdown, content_html)
    values
    (
        '动物迷城/道具总览',
        'animal-town-items',
        '动物迷城道具系统骨架',
        $markdown$
# 动物迷城/道具总览

## 建议补充
- 常用工具
- 违禁品与隐藏物资
- 消耗品与交易品
- 关键剧情道具

推荐继续拆分：
- [[动物迷城/道具/工具]]
- [[动物迷城/道具/违禁品]]
- [[动物迷城/道具/资源]]

关联词条：
- [[动物迷城/核心机制]]
- [[动物迷城/地图总览]]
- [[动物迷城/任务攻略]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/道具总览

## 建议补充
- 常用工具
- 违禁品与隐藏物资
- 消耗品与交易品
- 关键剧情道具

推荐继续拆分：
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E9%81%93%E5%85%B7%2F%E5%B7%A5%E5%85%B7" data-router-link="true">动物迷城/道具/工具</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E9%81%93%E5%85%B7%2F%E8%BF%9D%E7%A6%81%E5%93%81" data-router-link="true">动物迷城/道具/违禁品</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E9%81%93%E5%85%B7%2F%E8%B5%84%E6%BA%90" data-router-link="true">动物迷城/道具/资源</a>

关联词条：
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a></pre>
$html$
    ),
    (
        '动物迷城/技能总览',
        'animal-town-skills',
        '动物迷城技能系统骨架',
        $markdown$
# 动物迷城/技能总览

## 建议补充
- 基础技能分类
- 获取方式
- 升级路径
- 技能判定影响

推荐继续拆分：
- [[动物迷城/技能/基础技能]]
- [[动物迷城/技能/特殊技能]]
- [[动物迷城/技能/制作技能]]

关联词条：
- [[动物迷城/核心机制]]
- [[动物迷城/角色/主角]]
- [[动物迷城/角色/关键 NPC]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/技能总览

## 建议补充
- 基础技能分类
- 获取方式
- 升级路径
- 技能判定影响

推荐继续拆分：
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E6%8A%80%E8%83%BD%2F%E5%9F%BA%E7%A1%80%E6%8A%80%E8%83%BD" data-router-link="true">动物迷城/技能/基础技能</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E6%8A%80%E8%83%BD%2F%E7%89%B9%E6%AE%8A%E6%8A%80%E8%83%BD" data-router-link="true">动物迷城/技能/特殊技能</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E6%8A%80%E8%83%BD%2F%E5%88%B6%E4%BD%9C%E6%8A%80%E8%83%BD" data-router-link="true">动物迷城/技能/制作技能</a>

关联词条：
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-character-protagonist" data-router-link="true">动物迷城/角色/主角</a>
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a></pre>
$html$
    ),
    (
        '动物迷城/阵营关系',
        'animal-town-factions',
        '动物迷城阵营关系骨架',
        $markdown$
# 动物迷城/阵营关系

## 建议补充
- 主要阵营划分
- 敌对与合作关系
- 关键人物
- 阵营任务与结局影响

推荐继续拆分：
- [[动物迷城/阵营/囚犯]]
- [[动物迷城/阵营/狱警]]
- [[动物迷城/阵营/商人]]

关联词条：
- [[动物迷城/角色图鉴]]
- [[动物迷城/任务攻略]]
- [[动物迷城/结局路线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/阵营关系

## 建议补充
- 主要阵营划分
- 敌对与合作关系
- 关键人物
- 阵营任务与结局影响

推荐继续拆分：
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E9%98%B5%E8%90%A5%2F%E5%9B%9A%E7%8A%AF" data-router-link="true">动物迷城/阵营/囚犯</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E9%98%B5%E8%90%A5%2F%E7%8B%B1%E8%AD%A6" data-router-link="true">动物迷城/阵营/狱警</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E9%98%B5%E8%90%A5%2F%E5%95%86%E4%BA%BA" data-router-link="true">动物迷城/阵营/商人</a>

关联词条：
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a></pre>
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
    from tmp_animal_town_system_seed seed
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
    from tmp_animal_town_system_seed seed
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
    where e.slug in (select slug from tmp_animal_town_system_seed)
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
    from tmp_animal_town_system_seed seed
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
            ('animal-town-index', '动物迷城/道具总览'),
            ('animal-town-index', '动物迷城/技能总览'),
            ('animal-town-index', '动物迷城/阵营关系'),
            ('animal-town-items', '动物迷城/核心机制'),
            ('animal-town-items', '动物迷城/地图总览'),
            ('animal-town-items', '动物迷城/任务攻略'),
            ('animal-town-skills', '动物迷城/核心机制'),
            ('animal-town-skills', '动物迷城/角色/主角'),
            ('animal-town-skills', '动物迷城/角色/关键 NPC'),
            ('animal-town-factions', '动物迷城/角色图鉴'),
            ('animal-town-factions', '动物迷城/任务攻略'),
            ('animal-town-factions', '动物迷城/结局路线')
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
    set content_markdown = $markdown$
# 动物迷城/专题首页

欢迎来到动物迷城 Wiki。

建议先从以下词条开始搭建：
- [[动物迷城/新手入门]]
- [[动物迷城/核心机制]]
- [[动物迷城/角色图鉴]]
- [[动物迷城/地图总览]]
- [[动物迷城/任务攻略]]
- [[动物迷城/结局路线]]
- [[动物迷城/道具总览]]
- [[动物迷城/技能总览]]
- [[动物迷城/阵营关系]]

后续可以继续向下拆分为：
- [[动物迷城/角色/角色名]]
- [[动物迷城/地图/区域名]]
- [[动物迷城/任务/任务名]]
- [[动物迷城/结局/结局名]]
- [[动物迷城/道具/道具名]]
- [[动物迷城/技能/技能名]]
- [[动物迷城/阵营/阵营名]]
$markdown$,
        content_html = $html$
<pre class="wiki-rendered"># 动物迷城/专题首页

欢迎来到动物迷城 Wiki。

建议先从以下词条开始搭建：
- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>
- <a class="wiki-link" href="/entries/animal-town-items" data-router-link="true">动物迷城/道具总览</a>
- <a class="wiki-link" href="/entries/animal-town-skills" data-router-link="true">动物迷城/技能总览</a>
- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a>

后续可以继续向下拆分为：
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E8%A7%92%E8%89%B2%2F%E8%A7%92%E8%89%B2%E5%90%8D" data-router-link="true">动物迷城/角色/角色名</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E5%9C%B0%E5%9B%BE%2F%E5%8C%BA%E5%9F%9F%E5%90%8D" data-router-link="true">动物迷城/地图/区域名</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E4%BB%BB%E5%8A%A1%2F%E4%BB%BB%E5%8A%A1%E5%90%8D" data-router-link="true">动物迷城/任务/任务名</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E7%BB%93%E5%B1%80%2F%E7%BB%93%E5%B1%80%E5%90%8D" data-router-link="true">动物迷城/结局/结局名</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E9%81%93%E5%85%B7%2F%E9%81%93%E5%85%B7%E5%90%8D" data-router-link="true">动物迷城/道具/道具名</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E6%8A%80%E8%83%BD%2F%E6%8A%80%E8%83%BD%E5%90%8D" data-router-link="true">动物迷城/技能/技能名</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E9%98%B5%E8%90%A5%2F%E9%98%B5%E8%90%A5%E5%90%8D" data-router-link="true">动物迷城/阵营/阵营名</a></pre>
$html$
    where entry_id = (select id from entry where slug = 'animal-town-index');
end $$;

select
    id,
    title,
    slug,
    status,
    current_version_id
from entry
where slug in (
    'animal-town-items',
    'animal-town-skills',
    'animal-town-factions'
)
order by slug;
