-- 说明：
-- 1. 这个脚本用于给“动物迷城”的第七批道具系统页补充第一轮可读内容。
-- 2. 请先执行 09-animal-town-systems-seed.sql；如果已执行 10 / 14 / 17，相关回链会更完整。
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

    create temporary table tmp_animal_town_seventh_batch_content (
        entry_slug         varchar(200),
        summary            varchar(500),
        content_markdown   text,
        content_html       text
    ) on commit drop;

    insert into tmp_animal_town_seventh_batch_content (entry_slug, summary, content_markdown, content_html)
    values
    (
        'animal-town-items',
        '动物迷城道具总览页首批实装版，先整理道具分类、价值判断与和资源循环的关系。',
        $markdown$
# 动物迷城/道具总览

道具总览页的作用，不是把所有东西堆成清单，而是帮读者建立“什么该留、什么该卖、什么该立刻处理”的判断框架。
只要这页结构清楚，资源页、违禁品页和工坊页的价值就能被统一理解。

## 道具总览最该先回答什么

- 道具大致分成哪些类型
- 哪些道具主要服务于生存和推进
- 哪些道具会和交易、制作、风险管理直接相关

## 第一轮建议先按三层来写

### 1. 大类划分

- [[动物迷城/道具/资源]]
- [[动物迷城/道具/违禁品]]
- 工具与功能性道具

### 2. 价值判断

- 什么适合囤积
- 什么适合尽快兑现
- 什么持有本身就会带来风险

### 3. 关联页面

- [[动物迷城/地图/工坊]]
- [[动物迷城/技能/制作技能]]
- [[动物迷城/阵营/商人]]

## 为什么道具总览现在值得补

- 它能让 [[动物迷城/任务/支线]] 的奖励价值更容易比较。
- 它能把 [[动物迷城/道具/资源]] 和 [[动物迷城/道具/违禁品]] 放进同一个决策框架里。
- 它也能帮助后面真正开始录具体物品时，不至于页面风格发散。

## 继续阅读

- [[动物迷城/道具/资源]]
- [[动物迷城/道具/违禁品]]
- [[动物迷城/地图/工坊]]
- [[动物迷城/阵营/商人]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/道具总览

道具总览页的作用，不是把所有东西堆成清单，而是帮读者建立“什么该留、什么该卖、什么该立刻处理”的判断框架。
只要这页结构清楚，资源页、违禁品页和工坊页的价值就能被统一理解。

## 道具总览最该先回答什么

- 道具大致分成哪些类型
- 哪些道具主要服务于生存和推进
- 哪些道具会和交易、制作、风险管理直接相关

## 第一轮建议先按三层来写

### 1. 大类划分

- <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a>
- <a class="wiki-link" href="/entries/animal-town-item-contraband" data-router-link="true">动物迷城/道具/违禁品</a>
- 工具与功能性道具

### 2. 价值判断

- 什么适合囤积
- 什么适合尽快兑现
- 什么持有本身就会带来风险

### 3. 关联页面

- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>
- <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a>
- <a class="wiki-link" href="/entries/animal-town-faction-merchants" data-router-link="true">动物迷城/阵营/商人</a>

## 为什么道具总览现在值得补

- 它能让 <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a> 的奖励价值更容易比较。
- 它能把 <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a> 和 <a class="wiki-link" href="/entries/animal-town-item-contraband" data-router-link="true">动物迷城/道具/违禁品</a> 放进同一个决策框架里。
- 它也能帮助后面真正开始录具体物品时，不至于页面风格发散。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a>
- <a class="wiki-link" href="/entries/animal-town-item-contraband" data-router-link="true">动物迷城/道具/违禁品</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>
- <a class="wiki-link" href="/entries/animal-town-faction-merchants" data-router-link="true">动物迷城/阵营/商人</a></pre>
$html$
    ),
    (
        'animal-town-item-resources',
        '动物迷城资源页首批实装版，先整理常见素材、用途分流与和制作交易的关系。',
        $markdown$
# 动物迷城/道具/资源

资源页最有用的地方，不是告诉你“这东西存在”，而是告诉你“拿到以后该怎么处理最值”。
只要这页和工坊页、商人页、制作技能页连起来，资源体系就会变得非常清楚。

## 第一轮最该记录的内容

### 资源分层

- 常见基础素材
- 稀缺或高价值素材
- 只在特定路线、地点或时段稳定出现的素材

### 用途分流

- 适合直接卖给 [[动物迷城/阵营/商人]] 的资源
- 适合留给 [[动物迷城/技能/制作技能]] 的资源
- 适合任务上交或关系经营的资源

### 记录重点

- 获取来源是否稳定
- 是否存在更高价值的后续加工
- 是否会和违禁风险、阵营关系挂钩

## 为什么资源页要尽早补

- 它是连接探索、交易、制作和支线收益判断的中轴。
- 如果没有这页，很多地图页里出现的掉落信息都会很散。
- 它也能帮助你后续录真实物品时，更快决定归类方式。

## 继续阅读

- [[动物迷城/道具总览]]
- [[动物迷城/地图/工坊]]
- [[动物迷城/技能/制作技能]]
- [[动物迷城/阵营/商人]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/道具/资源

资源页最有用的地方，不是告诉你“这东西存在”，而是告诉你“拿到以后该怎么处理最值”。
只要这页和工坊页、商人页、制作技能页连起来，资源体系就会变得非常清楚。

## 第一轮最该记录的内容

### 资源分层

- 常见基础素材
- 稀缺或高价值素材
- 只在特定路线、地点或时段稳定出现的素材

### 用途分流

- 适合直接卖给 <a class="wiki-link" href="/entries/animal-town-faction-merchants" data-router-link="true">动物迷城/阵营/商人</a> 的资源
- 适合留给 <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a> 的资源
- 适合任务上交或关系经营的资源

### 记录重点

- 获取来源是否稳定
- 是否存在更高价值的后续加工
- 是否会和违禁风险、阵营关系挂钩

## 为什么资源页要尽早补

- 它是连接探索、交易、制作和支线收益判断的中轴。
- 如果没有这页，很多地图页里出现的掉落信息都会很散。
- 它也能帮助你后续录真实物品时，更快决定归类方式。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-items" data-router-link="true">动物迷城/道具总览</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>
- <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a>
- <a class="wiki-link" href="/entries/animal-town-faction-merchants" data-router-link="true">动物迷城/阵营/商人</a></pre>
$html$
    ),
    (
        'animal-town-item-contraband',
        '动物迷城违禁品页首批实装版，先整理风险来源、处理方式与和阵营压力的关系。',
        $markdown$
# 动物迷城/道具/违禁品

违禁品页最重要的不是列名字，而是解释“为什么同样是一件东西，有时是高收益机会，有时却会直接变成风险源”。
这页会天然连接狱警、阵营关系、交易和路线选择。

## 第一轮建议先写什么

### 风险判断

- 哪些场景持有风险最高
- 哪些时段、地点更容易出事
- 哪些主线或阵营状态会放大风险

### 处理方式

- 适合立刻出手的违禁品
- 适合暂时保留、等待更高收益的违禁品
- 适合通过特殊技能、支线或阵营关系消化的违禁品

### 关联页面

- [[动物迷城/阵营/狱警]]
- [[动物迷城/阵营关系]]
- [[动物迷城/任务/支线]]
- [[动物迷城/结局路线]]

## 为什么违禁品页值得单独成页

- 它能解释很多“资源很多但还是不敢拿”的真实决策。
- 它会让狱警页和商人页的风险收益对比更具体。
- 如果后面开始录真实道具，这页会成为高风险物品的天然入口。

## 继续阅读

- [[动物迷城/道具总览]]
- [[动物迷城/阵营/狱警]]
- [[动物迷城/阵营关系]]
- [[动物迷城/任务/支线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/道具/违禁品

违禁品页最重要的不是列名字，而是解释“为什么同样是一件东西，有时是高收益机会，有时却会直接变成风险源”。
这页会天然连接狱警、阵营关系、交易和路线选择。

## 第一轮建议先写什么

### 风险判断

- 哪些场景持有风险最高
- 哪些时段、地点更容易出事
- 哪些主线或阵营状态会放大风险

### 处理方式

- 适合立刻出手的违禁品
- 适合暂时保留、等待更高收益的违禁品
- 适合通过特殊技能、支线或阵营关系消化的违禁品

### 关联页面

- <a class="wiki-link" href="/entries/animal-town-faction-guards" data-router-link="true">动物迷城/阵营/狱警</a>
- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>

## 为什么违禁品页值得单独成页

- 它能解释很多“资源很多但还是不敢拿”的真实决策。
- 它会让狱警页和商人页的风险收益对比更具体。
- 如果后面开始录真实道具，这页会成为高风险物品的天然入口。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-items" data-router-link="true">动物迷城/道具总览</a>
- <a class="wiki-link" href="/entries/animal-town-faction-guards" data-router-link="true">动物迷城/阵营/狱警</a>
- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a></pre>
$html$
    );

    update entry_version version
    set summary = seed.summary,
        content_markdown = seed.content_markdown,
        content_html = seed.content_html
    from entry e
    join tmp_animal_town_seventh_batch_content seed
      on seed.entry_slug = e.slug
    where version.id = e.current_version_id;

    update entry e
    set updated_at = current_timestamp
    from tmp_animal_town_seventh_batch_content seed
    where e.slug = seed.entry_slug;

    insert into wiki_category (name, slug, created_at, updated_at)
    values
        ('动物迷城', 'animal-town', current_timestamp, current_timestamp),
        ('道具', 'item', current_timestamp, current_timestamp),
        ('资源', 'resource', current_timestamp, current_timestamp),
        ('违禁品', 'contraband', current_timestamp, current_timestamp)
    on conflict (name) do update
        set updated_at = excluded.updated_at;

    delete from entry_category
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-items',
            'animal-town-item-resources',
            'animal-town-item-contraband'
        )
    );

    insert into entry_category (entry_id, category_id, created_at)
    select
        e.id,
        c.id,
        current_timestamp
    from (
        values
            ('animal-town-items', '动物迷城'),
            ('animal-town-items', '道具'),
            ('animal-town-item-resources', '动物迷城'),
            ('animal-town-item-resources', '道具'),
            ('animal-town-item-resources', '资源'),
            ('animal-town-item-contraband', '动物迷城'),
            ('animal-town-item-contraband', '道具'),
            ('animal-town-item-contraband', '违禁品')
    ) as mapping(entry_slug, category_name)
    join entry e on e.slug = mapping.entry_slug
    join wiki_category c on c.name = mapping.category_name
    on conflict (entry_id, category_id) do nothing;

    delete from entry_link
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-items',
            'animal-town-item-resources',
            'animal-town-item-contraband'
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
            ('animal-town-items', '动物迷城/道具/资源'),
            ('animal-town-items', '动物迷城/道具/违禁品'),
            ('animal-town-items', '动物迷城/地图/工坊'),
            ('animal-town-items', '动物迷城/技能/制作技能'),
            ('animal-town-items', '动物迷城/阵营/商人'),
            ('animal-town-items', '动物迷城/任务/支线'),
            ('animal-town-item-resources', '动物迷城/道具总览'),
            ('animal-town-item-resources', '动物迷城/地图/工坊'),
            ('animal-town-item-resources', '动物迷城/技能/制作技能'),
            ('animal-town-item-resources', '动物迷城/阵营/商人'),
            ('animal-town-item-contraband', '动物迷城/道具总览'),
            ('animal-town-item-contraband', '动物迷城/阵营/狱警'),
            ('animal-town-item-contraband', '动物迷城/阵营关系'),
            ('animal-town-item-contraband', '动物迷城/任务/支线'),
            ('animal-town-item-contraband', '动物迷城/结局路线')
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
        '首批真实内容补全（第七轮）',
        current_timestamp
    from entry e
    where e.slug in (
        'animal-town-items',
        'animal-town-item-resources',
        'animal-town-item-contraband'
    )
    and not exists (
        select 1
        from entry_audit_log log
        where log.entry_id = e.id
          and log.version_id = e.current_version_id
          and log.action = 'UPDATE'
          and log.remark = '首批真实内容补全（第七轮）'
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
    'animal-town-items',
    'animal-town-item-resources',
    'animal-town-item-contraband'
)
order by e.slug;
