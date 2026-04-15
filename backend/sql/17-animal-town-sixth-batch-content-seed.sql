-- 说明：
-- 1. 这个脚本用于给“动物迷城”的第六批高价值明细页补充第一轮可读内容。
-- 2. 请先执行 10-animal-town-systems-subpages-seed.sql；如果已执行 14 / 15 / 16，相关回链会更完整。
-- 3. 脚本会更新当前版本内容、摘要、分类和内部链接，可重复执行。

do $$
declare
    v_operator_id bigint;
begin
    select coalesce(
        (select id from app_user where username = 'admin' order by id limit 1),
        (select id from app_user order by id limit 1)
    )
    into v_operator_id;

    if v_operator_id is null then
        raise exception 'No app_user found. Please run 05-admin-seed.sql or create a user first.';
    end if;

    create temporary table tmp_animal_town_sixth_batch_content (
        entry_slug         varchar(200),
        summary            varchar(500),
        content_markdown   text,
        content_html       text
    ) on commit drop;

    insert into tmp_animal_town_sixth_batch_content (entry_slug, summary, content_markdown, content_html)
    values
    (
        'animal-town-skill-crafting',
        '动物迷城制作技能页首批实装版，先整理资源转化价值、工坊联动与前中期收益判断。',
        $markdown$
# 动物迷城/技能/制作技能

制作技能页的重点不是列配方，而是解释“为什么有些资源在拿到之前不值钱，学会加工以后就完全不一样”。
只要这页结构清楚，工坊页、资源页和支线页就能被串成一条完整收益链。

## 制作技能为什么要单独看

- 它直接影响 [[动物迷城/地图/工坊]] 的价值上限。
- 它能把 [[动物迷城/道具/资源]] 从“收集目录”变成“可兑现收益”。
- 很多支线之所以值得做，就是因为它们会提高制作能力或提供关键材料。

## 第一轮最该记录的内容

### 技能用途

- 能加工哪些常见资源
- 能解决哪些前期短缺问题
- 能否打开新的稳定收益循环

### 成长方式

- 提升制作技能主要靠什么
- 是否需要特定地点或特定 NPC 支持
- 是否会被主线推进或支线完成度影响

### 使用判断

- 什么阶段开始投入最划算
- 什么情况下制作比直接交易更值
- 哪些配方或产出最值得优先记录

## 为什么这页能带动其他页面

- 它会反过来解释 [[动物迷城/任务/支线]] 为什么值得做。
- 它会让 [[动物迷城/地图/工坊]] 不只是地点介绍，而是功能入口。
- 它也能帮助后续资源页区分“普通素材”和“核心材料”。

## 继续阅读

- [[动物迷城/技能总览]]
- [[动物迷城/地图/工坊]]
- [[动物迷城/道具/资源]]
- [[动物迷城/任务/支线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/技能/制作技能

制作技能页的重点不是列配方，而是解释“为什么有些资源在拿到之前不值钱，学会加工以后就完全不一样”。
只要这页结构清楚，工坊页、资源页和支线页就能被串成一条完整收益链。

## 制作技能为什么要单独看

- 它直接影响 <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a> 的价值上限。
- 它能把 <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a> 从“收集目录”变成“可兑现收益”。
- 很多支线之所以值得做，就是因为它们会提高制作能力或提供关键材料。

## 第一轮最该记录的内容

### 技能用途

- 能加工哪些常见资源
- 能解决哪些前期短缺问题
- 能否打开新的稳定收益循环

### 成长方式

- 提升制作技能主要靠什么
- 是否需要特定地点或特定 NPC 支持
- 是否会被主线推进或支线完成度影响

### 使用判断

- 什么阶段开始投入最划算
- 什么情况下制作比直接交易更值
- 哪些配方或产出最值得优先记录

## 为什么这页能带动其他页面

- 它会反过来解释 <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a> 为什么值得做。
- 它会让 <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a> 不只是地点介绍，而是功能入口。
- 它也能帮助后续资源页区分“普通素材”和“核心材料”。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-skills" data-router-link="true">动物迷城/技能总览</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>
- <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a></pre>
$html$
    ),
    (
        'animal-town-faction-prisoners',
        '动物迷城囚犯阵营页首批实装版，先整理内部结构、资源网络与和主线支线的关系。',
        $markdown$
# 动物迷城/阵营/囚犯

囚犯阵营页的价值，在于把零散角色和零散事件重新看成一个会互相传导的网络。
很多前期看似小规模的关系变化，最后都会先在这个阵营里显现出来。

## 第一轮应该先写什么

### 阵营结构

- 谁是高影响力人物
- 哪些小团体最值得区分
- 哪些区域更容易接触到他们

### 资源与信息

- 他们能提供什么交易、帮助或情报
- 哪些信息只会在囚犯阵营里流通
- 哪些资源循环依赖和他们建立关系

### 和主线支线的关系

- 哪些主线节点会改变囚犯阵营态度
- 哪些支线是经营这个阵营的关键入口
- 哪些关系会反过来影响结局路线

## 为什么囚犯页值得优先补

- 它能帮 [[动物迷城/角色/关键 NPC]] 找到更清晰的组织背景。
- 它能解释为什么某些支线收益看似普通，长期却特别高。
- 它也会让阵营页从抽象立场变成可操作的信息网络。

## 建议的补充顺序

1. 先写高频接触人群和稳定收益关系
2. 再写会改变主线节奏的人物和事件
3. 最后补隐藏立场、内部分裂和特殊路线

## 继续阅读

- [[动物迷城/阵营关系]]
- [[动物迷城/角色/关键 NPC]]
- [[动物迷城/任务/支线]]
- [[动物迷城/结局路线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/阵营/囚犯

囚犯阵营页的价值，在于把零散角色和零散事件重新看成一个会互相传导的网络。
很多前期看似小规模的关系变化，最后都会先在这个阵营里显现出来。

## 第一轮应该先写什么

### 阵营结构

- 谁是高影响力人物
- 哪些小团体最值得区分
- 哪些区域更容易接触到他们

### 资源与信息

- 他们能提供什么交易、帮助或情报
- 哪些信息只会在囚犯阵营里流通
- 哪些资源循环依赖和他们建立关系

### 和主线支线的关系

- 哪些主线节点会改变囚犯阵营态度
- 哪些支线是经营这个阵营的关键入口
- 哪些关系会反过来影响结局路线

## 为什么囚犯页值得优先补

- 它能帮 <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a> 找到更清晰的组织背景。
- 它能解释为什么某些支线收益看似普通，长期却特别高。
- 它也会让阵营页从抽象立场变成可操作的信息网络。

## 建议的补充顺序

1. 先写高频接触人群和稳定收益关系
2. 再写会改变主线节奏的人物和事件
3. 最后补隐藏立场、内部分裂和特殊路线

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a>
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a></pre>
$html$
    ),
    (
        'animal-town-faction-merchants',
        '动物迷城商人阵营页首批实装版，先整理交易逻辑、资源入口与和工坊收益的关系。',
        $markdown$
# 动物迷城/阵营/商人

商人阵营页最重要的价值，是把“交易”从一次性买卖提升成长期资源配置问题。
只要这页清楚，很多道具页、资源页和工坊页里的价值判断都会更容易落地。

## 第一轮最值得记录的内容

### 交易定位

- 他们主要卖什么、收什么
- 哪些资源在这里最有流动性
- 哪些交易会在前中期特别关键

### 和资源体系的关系

- 哪些材料更适合卖掉
- 哪些材料更适合留给 [[动物迷城/技能/制作技能]]
- 哪些时候交易比自己加工更划算

### 和路线的关系

- 哪些支线会提升交易收益
- 哪些阵营关系会影响商人态度
- 哪些结局或路线会改变交易环境

## 为什么商人页值得补

- 它能帮助 [[动物迷城/道具/资源]] 不再只是材料清单。
- 它会让 [[动物迷城/地图/工坊]] 的收益判断更具体。
- 它也能解释为什么有些支线的长期价值远大于一次性奖励。

## 建议的补充顺序

1. 先写高频交易资源
2. 再写会影响商人关系的支线和事件
3. 最后补特殊商品、隐藏入口和路线差异

## 继续阅读

- [[动物迷城/阵营关系]]
- [[动物迷城/道具/资源]]
- [[动物迷城/地图/工坊]]
- [[动物迷城/任务/支线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/阵营/商人

商人阵营页最重要的价值，是把“交易”从一次性买卖提升成长期资源配置问题。
只要这页清楚，很多道具页、资源页和工坊页里的价值判断都会更容易落地。

## 第一轮最值得记录的内容

### 交易定位

- 他们主要卖什么、收什么
- 哪些资源在这里最有流动性
- 哪些交易会在前中期特别关键

### 和资源体系的关系

- 哪些材料更适合卖掉
- 哪些材料更适合留给 <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a>
- 哪些时候交易比自己加工更划算

### 和路线的关系

- 哪些支线会提升交易收益
- 哪些阵营关系会影响商人态度
- 哪些结局或路线会改变交易环境

## 为什么商人页值得补

- 它能帮助 <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a> 不再只是材料清单。
- 它会让 <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a> 的收益判断更具体。
- 它也能解释为什么有些支线的长期价值远大于一次性奖励。

## 建议的补充顺序

1. 先写高频交易资源
2. 再写会影响商人关系的支线和事件
3. 最后补特殊商品、隐藏入口和路线差异

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a>
- <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a></pre>
$html$
    );

    update entry_version version
    set summary = seed.summary,
        content_markdown = seed.content_markdown,
        content_html = seed.content_html
    from entry e
    join tmp_animal_town_sixth_batch_content seed
      on seed.entry_slug = e.slug
    where version.id = e.current_version_id;

    update entry e
    set updated_at = current_timestamp
    from tmp_animal_town_sixth_batch_content seed
    where e.slug = seed.entry_slug;

    insert into wiki_category (name, slug, created_at, updated_at)
    values
        ('动物迷城', 'animal-town', current_timestamp, current_timestamp),
        ('技能', 'skill', current_timestamp, current_timestamp),
        ('阵营', 'faction', current_timestamp, current_timestamp),
        ('制作技能', 'crafting-skill', current_timestamp, current_timestamp),
        ('囚犯', 'prisoners', current_timestamp, current_timestamp),
        ('商人', 'merchants', current_timestamp, current_timestamp)
    on conflict (name) do update
        set updated_at = excluded.updated_at;

    delete from entry_category
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-skill-crafting',
            'animal-town-faction-prisoners',
            'animal-town-faction-merchants'
        )
    );

    insert into entry_category (entry_id, category_id, created_at)
    select
        e.id,
        c.id,
        current_timestamp
    from (
        values
            ('animal-town-skill-crafting', '动物迷城'),
            ('animal-town-skill-crafting', '技能'),
            ('animal-town-skill-crafting', '制作技能'),
            ('animal-town-faction-prisoners', '动物迷城'),
            ('animal-town-faction-prisoners', '阵营'),
            ('animal-town-faction-prisoners', '囚犯'),
            ('animal-town-faction-merchants', '动物迷城'),
            ('animal-town-faction-merchants', '阵营'),
            ('animal-town-faction-merchants', '商人')
    ) as mapping(entry_slug, category_name)
    join entry e on e.slug = mapping.entry_slug
    join wiki_category c on c.name = mapping.category_name
    on conflict (entry_id, category_id) do nothing;

    delete from entry_link
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-skill-crafting',
            'animal-town-faction-prisoners',
            'animal-town-faction-merchants'
        )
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
            ('animal-town-skill-crafting', '动物迷城/技能总览'),
            ('animal-town-skill-crafting', '动物迷城/地图/工坊'),
            ('animal-town-skill-crafting', '动物迷城/道具/资源'),
            ('animal-town-skill-crafting', '动物迷城/任务/支线'),
            ('animal-town-faction-prisoners', '动物迷城/阵营关系'),
            ('animal-town-faction-prisoners', '动物迷城/角色/关键 NPC'),
            ('animal-town-faction-prisoners', '动物迷城/任务/支线'),
            ('animal-town-faction-prisoners', '动物迷城/结局路线'),
            ('animal-town-faction-merchants', '动物迷城/阵营关系'),
            ('animal-town-faction-merchants', '动物迷城/道具/资源'),
            ('animal-town-faction-merchants', '动物迷城/地图/工坊'),
            ('animal-town-faction-merchants', '动物迷城/任务/支线')
    ) as linked(entry_slug, title)
    join entry source_entry on source_entry.slug = linked.entry_slug
    left join entry target_entry
      on target_entry.title = linked.title
     and target_entry.deleted_at is null;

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
        e.current_version_id,
        'UPDATE',
        v_operator_id,
        '首批真实内容补全（第六轮）',
        current_timestamp
    from entry e
    where e.slug in (
        'animal-town-skill-crafting',
        'animal-town-faction-prisoners',
        'animal-town-faction-merchants'
    )
    and not exists (
        select 1
        from entry_audit_log log
        where log.entry_id = e.id
          and log.version_id = e.current_version_id
          and log.action = 'UPDATE'
          and log.remark = '首批真实内容补全（第六轮）'
    );
end $$;

select
    e.title,
    e.slug,
    version.summary,
    version.version_no,
    e.updated_at
from entry e
join entry_version version on version.id = e.current_version_id
where e.slug in (
    'animal-town-skill-crafting',
    'animal-town-faction-prisoners',
    'animal-town-faction-merchants'
)
order by e.slug;
