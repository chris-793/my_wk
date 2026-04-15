-- 说明：
-- 1. 这个脚本用于给“动物迷城”的第五批高价值明细页补充第一轮可读内容。
-- 2. 请先执行 10-animal-town-systems-subpages-seed.sql；如果已执行 14 / 15，相关回链会更完整。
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

    create temporary table tmp_animal_town_fifth_batch_content (
        entry_slug         varchar(200),
        summary            varchar(500),
        content_markdown   text,
        content_html       text
    ) on commit drop;

    insert into tmp_animal_town_fifth_batch_content (entry_slug, summary, content_markdown, content_html)
    values
    (
        'animal-town-skill-basic',
        '动物迷城基础技能页首批实装版，先整理前期高回报能力、判定用途与记录重点。',
        $markdown$
# 动物迷城/技能/基础技能

基础技能页最适合回答一个很实际的问题：前期到底先练什么最值。
这类技能通常不会直接决定路线结局，但会稳定影响探索效率、任务判定和资源积累速度。

## 基础技能为什么值得先补

- 它们往往是前期最常触发的能力判定来源。
- 它们决定很多“能不能稳定过”而不是“能不能偶尔赌过”的差别。
- 如果这页先清楚，后面写主角、任务和地图页时就能少很多重复解释。

## 第一轮最该整理的内容

### 技能类别

- 日常行动常用技能
- 信息获取类技能
- 资源积累类技能

### 记录重点

- 技能主要影响什么判定
- 提升方式是否稳定
- 前期投入后多久能看到回报

### 和其他页面的关系

- [[动物迷城/核心机制]]
- [[动物迷城/角色/主角]]
- [[动物迷城/任务/主线]]
- [[动物迷城/新手入门]]

## 读者最关心的三个问题

- 哪些技能在前三天就能体现价值
- 哪些技能虽然基础，但会成为中期门槛
- 哪些技能看似普通，却能降低大量试错成本

## 建议的补充顺序

1. 先写高频判定技能
2. 再写资源和探索效率技能
3. 最后补细分场景和边缘用途

## 继续阅读

- [[动物迷城/技能总览]]
- [[动物迷城/核心机制]]
- [[动物迷城/角色/主角]]
- [[动物迷城/任务/主线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/技能/基础技能

基础技能页最适合回答一个很实际的问题：前期到底先练什么最值。
这类技能通常不会直接决定路线结局，但会稳定影响探索效率、任务判定和资源积累速度。

## 基础技能为什么值得先补

- 它们往往是前期最常触发的能力判定来源。
- 它们决定很多“能不能稳定过”而不是“能不能偶尔赌过”的差别。
- 如果这页先清楚，后面写主角、任务和地图页时就能少很多重复解释。

## 第一轮最该整理的内容

### 技能类别

- 日常行动常用技能
- 信息获取类技能
- 资源积累类技能

### 记录重点

- 技能主要影响什么判定
- 提升方式是否稳定
- 前期投入后多久能看到回报

### 和其他页面的关系

- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-character-protagonist" data-router-link="true">动物迷城/角色/主角</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>

## 读者最关心的三个问题

- 哪些技能在前三天就能体现价值
- 哪些技能虽然基础，但会成为中期门槛
- 哪些技能看似普通，却能降低大量试错成本

## 建议的补充顺序

1. 先写高频判定技能
2. 再写资源和探索效率技能
3. 最后补细分场景和边缘用途

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-skills" data-router-link="true">动物迷城/技能总览</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-character-protagonist" data-router-link="true">动物迷城/角色/主角</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a></pre>
$html$
    ),
    (
        'animal-town-skill-special',
        '动物迷城特殊技能页首批实装版，先整理解锁来源、稀缺价值与和隐藏路线的关系。',
        $markdown$
# 动物迷城/技能/特殊技能

特殊技能页更适合用来解释“为什么某些路线会突然变得完全不同”。
和基础技能相比，这类能力往往更稀缺，也更容易和关键 NPC、特殊事件、结局条件绑定。

## 特殊技能页要优先讲什么

- 这些技能通常从哪里来
- 为什么它们会改变路线体验
- 哪些技能值得优先追踪，而不是拿到再说

## 第一轮建议先写的三类信息

### 解锁来源

- 关键 NPC 教授或触发
- 支线任务奖励
- 特定路线节点解锁

### 稀缺价值

- 是否只能在少数阶段获取
- 是否和隐藏事件强绑定
- 是否会影响高价值结局条件

### 记录方式

- 解锁时机
- 使用场景
- 替代方案是否存在

## 为什么特殊技能要单独看

- 它们常常不是“稳定效率提升”，而是“能不能进入某条路”的门票。
- 如果只把它们混在技能总览里，读者很难意识到优先级。
- 它们也是连接 [[动物迷城/角色/关键 NPC]]、[[动物迷城/结局路线]] 和 [[动物迷城/任务/支线]] 的好入口。

## 继续阅读

- [[动物迷城/技能总览]]
- [[动物迷城/角色/关键 NPC]]
- [[动物迷城/结局路线]]
- [[动物迷城/任务/支线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/技能/特殊技能

特殊技能页更适合用来解释“为什么某些路线会突然变得完全不同”。
和基础技能相比，这类能力往往更稀缺，也更容易和关键 NPC、特殊事件、结局条件绑定。

## 特殊技能页要优先讲什么

- 这些技能通常从哪里来
- 为什么它们会改变路线体验
- 哪些技能值得优先追踪，而不是拿到再说

## 第一轮建议先写的三类信息

### 解锁来源

- 关键 NPC 教授或触发
- 支线任务奖励
- 特定路线节点解锁

### 稀缺价值

- 是否只能在少数阶段获取
- 是否和隐藏事件强绑定
- 是否会影响高价值结局条件

### 记录方式

- 解锁时机
- 使用场景
- 替代方案是否存在

## 为什么特殊技能要单独看

- 它们常常不是“稳定效率提升”，而是“能不能进入某条路”的门票。
- 如果只把它们混在技能总览里，读者很难意识到优先级。
- 它们也是连接 <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a>、<a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a> 和 <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a> 的好入口。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-skills" data-router-link="true">动物迷城/技能总览</a>
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a></pre>
$html$
    ),
    (
        'animal-town-faction-guards',
        '动物迷城狱警阵营页首批实装版，先整理巡逻逻辑、风险来源与和主线结局的关系。',
        $markdown$
# 动物迷城/阵营/狱警

狱警阵营页最有价值的部分，不是简单描述“敌对关系”，而是解释他们如何塑造地图压力、行动风险和路线限制。
只要这页结构清楚，很多地图页和任务页里的危险信息就能有统一出口。

## 第一轮最该记录的内容

### 阵营职责

- 负责哪些区域的秩序维护
- 在哪些时段存在感最强
- 会通过什么方式干预玩家行动

### 风险来源

- 巡逻路径和高压时段
- 与违禁、冲突或潜行相关的惩罚
- 哪些选择会让狱警态度明显恶化

### 和主线结局的关系

- 哪些主线节点会提升或降低狱警压力
- 哪些阵营倾向会影响狱警互动方式
- 哪些结局路线会和狱警立场直接绑定

## 为什么狱警页值得优先补

- 它能解释 [[动物迷城/地图/牢房区]] 这类地点为什么有时安全、有时高压。
- 它能帮助 [[动物迷城/阵营关系]] 从抽象立场落到实际行为。
- 它也会让 [[动物迷城/结局路线]] 里的路线限制更容易理解。

## 建议的补充顺序

1. 先写高频出现的巡逻和压制逻辑
2. 再写和主线节点相关的态度变化
3. 最后补特殊角色、特殊事件和隐藏影响

## 继续阅读

- [[动物迷城/阵营关系]]
- [[动物迷城/地图/牢房区]]
- [[动物迷城/任务/主线]]
- [[动物迷城/结局路线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/阵营/狱警

狱警阵营页最有价值的部分，不是简单描述“敌对关系”，而是解释他们如何塑造地图压力、行动风险和路线限制。
只要这页结构清楚，很多地图页和任务页里的危险信息就能有统一出口。

## 第一轮最该记录的内容

### 阵营职责

- 负责哪些区域的秩序维护
- 在哪些时段存在感最强
- 会通过什么方式干预玩家行动

### 风险来源

- 巡逻路径和高压时段
- 与违禁、冲突或潜行相关的惩罚
- 哪些选择会让狱警态度明显恶化

### 和主线结局的关系

- 哪些主线节点会提升或降低狱警压力
- 哪些阵营倾向会影响狱警互动方式
- 哪些结局路线会和狱警立场直接绑定

## 为什么狱警页值得优先补

- 它能解释 <a class="wiki-link" href="/entries/animal-town-map-cell-block" data-router-link="true">动物迷城/地图/牢房区</a> 这类地点为什么有时安全、有时高压。
- 它能帮助 <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a> 从抽象立场落到实际行为。
- 它也会让 <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a> 里的路线限制更容易理解。

## 建议的补充顺序

1. 先写高频出现的巡逻和压制逻辑
2. 再写和主线节点相关的态度变化
3. 最后补特殊角色、特殊事件和隐藏影响

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a>
- <a class="wiki-link" href="/entries/animal-town-map-cell-block" data-router-link="true">动物迷城/地图/牢房区</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a></pre>
$html$
    );

    update entry_version version
    set summary = seed.summary,
        content_markdown = seed.content_markdown,
        content_html = seed.content_html
    from entry e
    join tmp_animal_town_fifth_batch_content seed
      on seed.entry_slug = e.slug
    where version.id = e.current_version_id;

    update entry e
    set updated_at = current_timestamp
    from tmp_animal_town_fifth_batch_content seed
    where e.slug = seed.entry_slug;

    insert into wiki_category (name, slug, created_at, updated_at)
    values
        ('动物迷城', 'animal-town', current_timestamp, current_timestamp),
        ('技能', 'skill', current_timestamp, current_timestamp),
        ('阵营', 'faction', current_timestamp, current_timestamp),
        ('基础技能', 'basic-skill', current_timestamp, current_timestamp),
        ('特殊技能', 'special-skill', current_timestamp, current_timestamp),
        ('狱警', 'guards', current_timestamp, current_timestamp)
    on conflict (name) do update
        set updated_at = excluded.updated_at;

    delete from entry_category
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-skill-basic',
            'animal-town-skill-special',
            'animal-town-faction-guards'
        )
    );

    insert into entry_category (entry_id, category_id, created_at)
    select
        e.id,
        c.id,
        current_timestamp
    from (
        values
            ('animal-town-skill-basic', '动物迷城'),
            ('animal-town-skill-basic', '技能'),
            ('animal-town-skill-basic', '基础技能'),
            ('animal-town-skill-special', '动物迷城'),
            ('animal-town-skill-special', '技能'),
            ('animal-town-skill-special', '特殊技能'),
            ('animal-town-faction-guards', '动物迷城'),
            ('animal-town-faction-guards', '阵营'),
            ('animal-town-faction-guards', '狱警')
    ) as mapping(entry_slug, category_name)
    join entry e on e.slug = mapping.entry_slug
    join wiki_category c on c.name = mapping.category_name
    on conflict (entry_id, category_id) do nothing;

    delete from entry_link
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-skill-basic',
            'animal-town-skill-special',
            'animal-town-faction-guards'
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
            ('animal-town-skill-basic', '动物迷城/技能总览'),
            ('animal-town-skill-basic', '动物迷城/核心机制'),
            ('animal-town-skill-basic', '动物迷城/角色/主角'),
            ('animal-town-skill-basic', '动物迷城/任务/主线'),
            ('animal-town-skill-basic', '动物迷城/新手入门'),
            ('animal-town-skill-special', '动物迷城/技能总览'),
            ('animal-town-skill-special', '动物迷城/角色/关键 NPC'),
            ('animal-town-skill-special', '动物迷城/结局路线'),
            ('animal-town-skill-special', '动物迷城/任务/支线'),
            ('animal-town-faction-guards', '动物迷城/阵营关系'),
            ('animal-town-faction-guards', '动物迷城/地图/牢房区'),
            ('animal-town-faction-guards', '动物迷城/任务/主线'),
            ('animal-town-faction-guards', '动物迷城/结局路线')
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
        '首批真实内容补全（第五轮）',
        current_timestamp
    from entry e
    where e.slug in (
        'animal-town-skill-basic',
        'animal-town-skill-special',
        'animal-town-faction-guards'
    )
    and not exists (
        select 1
        from entry_audit_log log
        where log.entry_id = e.id
          and log.version_id = e.current_version_id
          and log.action = 'UPDATE'
          and log.remark = '首批真实内容补全（第五轮）'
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
    'animal-town-skill-basic',
    'animal-town-skill-special',
    'animal-town-faction-guards'
)
order by e.slug;
