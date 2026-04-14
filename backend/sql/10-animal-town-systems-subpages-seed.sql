-- 说明：
-- 1. 这个脚本用于补充“动物迷城”专题中道具、技能、阵营三类的二级子页骨架。
-- 2. 请先执行 09-animal-town-systems-seed.sql。
-- 3. 执行完成后，会顺手刷新父级页的 content_markdown / content_html，使占位内部链接变成真实可跳转链接。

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

    create temporary table tmp_animal_town_system_sub_seed (
        title             varchar(200),
        slug              varchar(200),
        summary           varchar(500),
        content_markdown  text,
        content_html      text
    ) on commit drop;

    insert into tmp_animal_town_system_sub_seed (title, slug, summary, content_markdown, content_html)
    values
    (
        '动物迷城/道具/工具',
        'animal-town-item-tools',
        '动物迷城工具类道具模板',
        $markdown$
# 动物迷城/道具/工具

## 建议补充
- 工具名称
- 获取方式
- 使用条件
- 主要用途

关联词条：
- [[动物迷城/道具总览]]
- [[动物迷城/地图总览]]
- [[动物迷城/任务攻略]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/道具/工具

## 建议补充
- 工具名称
- 获取方式
- 使用条件
- 主要用途

关联词条：
- <a class="wiki-link" href="/entries/animal-town-items" data-router-link="true">动物迷城/道具总览</a>
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a></pre>
$html$
    ),
    (
        '动物迷城/道具/违禁品',
        'animal-town-item-contraband',
        '动物迷城违禁品模板',
        $markdown$
# 动物迷城/道具/违禁品

## 建议补充
- 违禁品名称
- 搜查风险
- 隐藏方式
- 触发后果

关联词条：
- [[动物迷城/道具总览]]
- [[动物迷城/核心机制]]
- [[动物迷城/阵营关系]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/道具/违禁品

## 建议补充
- 违禁品名称
- 搜查风险
- 隐藏方式
- 触发后果

关联词条：
- <a class="wiki-link" href="/entries/animal-town-items" data-router-link="true">动物迷城/道具总览</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a></pre>
$html$
    ),
    (
        '动物迷城/道具/资源',
        'animal-town-item-resources',
        '动物迷城资源类道具模板',
        $markdown$
# 动物迷城/道具/资源

## 建议补充
- 资源名称
- 产出地点
- 合成用途
- 稀缺程度

关联词条：
- [[动物迷城/道具总览]]
- [[动物迷城/地图/工坊]]
- [[动物迷城/技能/制作技能]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/道具/资源

## 建议补充
- 资源名称
- 产出地点
- 合成用途
- 稀缺程度

关联词条：
- <a class="wiki-link" href="/entries/animal-town-items" data-router-link="true">动物迷城/道具总览</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>
- <a class="wiki-link wiki-link-missing" href="/entries/new?title=%E5%8A%A8%E7%89%A9%E8%BF%B7%E5%9F%8E%2F%E6%8A%80%E8%83%BD%2F%E5%88%B6%E4%BD%9C%E6%8A%80%E8%83%BD" data-router-link="true">动物迷城/技能/制作技能</a></pre>
$html$
    ),
    (
        '动物迷城/技能/基础技能',
        'animal-town-skill-basic',
        '动物迷城基础技能模板',
        $markdown$
# 动物迷城/技能/基础技能

## 建议补充
- 技能名称
- 提升方式
- 影响判定
- 适用场景

关联词条：
- [[动物迷城/技能总览]]
- [[动物迷城/核心机制]]
- [[动物迷城/角色/主角]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/技能/基础技能

## 建议补充
- 技能名称
- 提升方式
- 影响判定
- 适用场景

关联词条：
- <a class="wiki-link" href="/entries/animal-town-skills" data-router-link="true">动物迷城/技能总览</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-character-protagonist" data-router-link="true">动物迷城/角色/主角</a></pre>
$html$
    ),
    (
        '动物迷城/技能/特殊技能',
        'animal-town-skill-special',
        '动物迷城特殊技能模板',
        $markdown$
# 动物迷城/技能/特殊技能

## 建议补充
- 技能来源
- 解锁条件
- 特殊效果
- 限制条件

关联词条：
- [[动物迷城/技能总览]]
- [[动物迷城/角色/关键 NPC]]
- [[动物迷城/结局路线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/技能/特殊技能

## 建议补充
- 技能来源
- 解锁条件
- 特殊效果
- 限制条件

关联词条：
- <a class="wiki-link" href="/entries/animal-town-skills" data-router-link="true">动物迷城/技能总览</a>
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a></pre>
$html$
    ),
    (
        '动物迷城/技能/制作技能',
        'animal-town-skill-crafting',
        '动物迷城制作技能模板',
        $markdown$
# 动物迷城/技能/制作技能

## 建议补充
- 技能名称
- 解锁途径
- 对应配方
- 素材消耗

关联词条：
- [[动物迷城/技能总览]]
- [[动物迷城/地图/工坊]]
- [[动物迷城/道具/资源]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/技能/制作技能

## 建议补充
- 技能名称
- 解锁途径
- 对应配方
- 素材消耗

关联词条：
- <a class="wiki-link" href="/entries/animal-town-skills" data-router-link="true">动物迷城/技能总览</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>
- <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a></pre>
$html$
    ),
    (
        '动物迷城/阵营/囚犯',
        'animal-town-faction-prisoners',
        '动物迷城囚犯阵营模板',
        $markdown$
# 动物迷城/阵营/囚犯

## 建议补充
- 阵营定位
- 主要成员
- 关系网络
- 任务与收益

关联词条：
- [[动物迷城/阵营关系]]
- [[动物迷城/角色图鉴]]
- [[动物迷城/任务攻略]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/阵营/囚犯

## 建议补充
- 阵营定位
- 主要成员
- 关系网络
- 任务与收益

关联词条：
- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a>
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a></pre>
$html$
    ),
    (
        '动物迷城/阵营/狱警',
        'animal-town-faction-guards',
        '动物迷城狱警阵营模板',
        $markdown$
# 动物迷城/阵营/狱警

## 建议补充
- 阵营职责
- 巡逻规律
- 敌对关系
- 关键事件

关联词条：
- [[动物迷城/阵营关系]]
- [[动物迷城/地图总览]]
- [[动物迷城/结局路线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/阵营/狱警

## 建议补充
- 阵营职责
- 巡逻规律
- 敌对关系
- 关键事件

关联词条：
- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a>
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a></pre>
$html$
    ),
    (
        '动物迷城/阵营/商人',
        'animal-town-faction-merchants',
        '动物迷城商人阵营模板',
        $markdown$
# 动物迷城/阵营/商人

## 建议补充
- 阵营作用
- 可交易内容
- 资源来源
- 关系与风险

关联词条：
- [[动物迷城/阵营关系]]
- [[动物迷城/道具总览]]
- [[动物迷城/角色图鉴]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/阵营/商人

## 建议补充
- 阵营作用
- 可交易内容
- 资源来源
- 关系与风险

关联词条：
- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a>
- <a class="wiki-link" href="/entries/animal-town-items" data-router-link="true">动物迷城/道具总览</a>
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a></pre>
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
    from tmp_animal_town_system_sub_seed seed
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
    from tmp_animal_town_system_sub_seed seed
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
    where e.slug in (select slug from tmp_animal_town_system_sub_seed)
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
    from tmp_animal_town_system_sub_seed seed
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
            ('animal-town-items', '动物迷城/道具/工具'),
            ('animal-town-items', '动物迷城/道具/违禁品'),
            ('animal-town-items', '动物迷城/道具/资源'),
            ('animal-town-skills', '动物迷城/技能/基础技能'),
            ('animal-town-skills', '动物迷城/技能/特殊技能'),
            ('animal-town-skills', '动物迷城/技能/制作技能'),
            ('animal-town-factions', '动物迷城/阵营/囚犯'),
            ('animal-town-factions', '动物迷城/阵营/狱警'),
            ('animal-town-factions', '动物迷城/阵营/商人'),
            ('animal-town-item-tools', '动物迷城/道具总览'),
            ('animal-town-item-tools', '动物迷城/地图总览'),
            ('animal-town-item-tools', '动物迷城/任务攻略'),
            ('animal-town-item-contraband', '动物迷城/道具总览'),
            ('animal-town-item-contraband', '动物迷城/核心机制'),
            ('animal-town-item-contraband', '动物迷城/阵营关系'),
            ('animal-town-item-resources', '动物迷城/道具总览'),
            ('animal-town-item-resources', '动物迷城/地图/工坊'),
            ('animal-town-item-resources', '动物迷城/技能/制作技能'),
            ('animal-town-skill-basic', '动物迷城/技能总览'),
            ('animal-town-skill-basic', '动物迷城/核心机制'),
            ('animal-town-skill-basic', '动物迷城/角色/主角'),
            ('animal-town-skill-special', '动物迷城/技能总览'),
            ('animal-town-skill-special', '动物迷城/角色/关键 NPC'),
            ('animal-town-skill-special', '动物迷城/结局路线'),
            ('animal-town-skill-crafting', '动物迷城/技能总览'),
            ('animal-town-skill-crafting', '动物迷城/地图/工坊'),
            ('animal-town-skill-crafting', '动物迷城/道具/资源'),
            ('animal-town-faction-prisoners', '动物迷城/阵营关系'),
            ('animal-town-faction-prisoners', '动物迷城/角色图鉴'),
            ('animal-town-faction-prisoners', '动物迷城/任务攻略'),
            ('animal-town-faction-guards', '动物迷城/阵营关系'),
            ('animal-town-faction-guards', '动物迷城/地图总览'),
            ('animal-town-faction-guards', '动物迷城/结局路线'),
            ('animal-town-faction-merchants', '动物迷城/阵营关系'),
            ('animal-town-faction-merchants', '动物迷城/道具总览'),
            ('animal-town-faction-merchants', '动物迷城/角色图鉴')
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
        content_html = $html$
<pre class="wiki-rendered"># 动物迷城/道具总览

## 建议补充
- 常用工具
- 违禁品与隐藏物资
- 消耗品与交易品
- 关键剧情道具

推荐继续拆分：
- <a class="wiki-link" href="/entries/animal-town-item-tools" data-router-link="true">动物迷城/道具/工具</a>
- <a class="wiki-link" href="/entries/animal-town-item-contraband" data-router-link="true">动物迷城/道具/违禁品</a>
- <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a>

关联词条：
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a></pre>
$html$
    where entry_id = (select id from entry where slug = 'animal-town-items');

    update entry_version
    set content_markdown = $markdown$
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
        content_html = $html$
<pre class="wiki-rendered"># 动物迷城/技能总览

## 建议补充
- 基础技能分类
- 获取方式
- 升级路径
- 技能判定影响

推荐继续拆分：
- <a class="wiki-link" href="/entries/animal-town-skill-basic" data-router-link="true">动物迷城/技能/基础技能</a>
- <a class="wiki-link" href="/entries/animal-town-skill-special" data-router-link="true">动物迷城/技能/特殊技能</a>
- <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a>

关联词条：
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-character-protagonist" data-router-link="true">动物迷城/角色/主角</a>
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a></pre>
$html$
    where entry_id = (select id from entry where slug = 'animal-town-skills');

    update entry_version
    set content_markdown = $markdown$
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
        content_html = $html$
<pre class="wiki-rendered"># 动物迷城/阵营关系

## 建议补充
- 主要阵营划分
- 敌对与合作关系
- 关键人物
- 阵营任务与结局影响

推荐继续拆分：
- <a class="wiki-link" href="/entries/animal-town-faction-prisoners" data-router-link="true">动物迷城/阵营/囚犯</a>
- <a class="wiki-link" href="/entries/animal-town-faction-guards" data-router-link="true">动物迷城/阵营/狱警</a>
- <a class="wiki-link" href="/entries/animal-town-faction-merchants" data-router-link="true">动物迷城/阵营/商人</a>

关联词条：
- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a></pre>
$html$
    where entry_id = (select id from entry where slug = 'animal-town-factions');
end $$;

select
    id,
    title,
    slug,
    status,
    current_version_id
from entry
where slug in (
    'animal-town-item-tools',
    'animal-town-item-contraband',
    'animal-town-item-resources',
    'animal-town-skill-basic',
    'animal-town-skill-special',
    'animal-town-skill-crafting',
    'animal-town-faction-prisoners',
    'animal-town-faction-guards',
    'animal-town-faction-merchants'
)
order by slug;
