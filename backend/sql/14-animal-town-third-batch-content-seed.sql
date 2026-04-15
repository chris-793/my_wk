-- 说明：
-- 1. 这个脚本用于给“动物迷城”的第三批核心子页补充第一轮可读内容。
-- 2. 请先执行 07-animal-town-subpages-seed.sql；如果已执行 09 / 10，相关回链会更完整。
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

    create temporary table tmp_animal_town_third_batch_content (
        entry_slug         varchar(200),
        summary            varchar(500),
        content_markdown   text,
        content_html       text
    ) on commit drop;

    insert into tmp_animal_town_third_batch_content (entry_slug, summary, content_markdown, content_html)
    values
    (
        'animal-town-character-key-npc',
        '动物迷城关键 NPC 页首批实装版，先整理优先记录对象、情报价值与和主线支线的关联。',
        $markdown$
# 动物迷城/角色/关键 NPC

关键 NPC 页的重点不是把所有角色一次写全，而是先筛出“最值得优先记录的人”。
只要一个角色同时影响主线、资源循环、关键地点或结局路线，它就值得先进入这个页面。

## 什么样的角色算关键 NPC

- 能稳定提供主线线索的人
- 能改变日常收益结构的人
- 会决定阵营态度或路线分歧的人
- 在固定时段、固定地点反复出现的人

## 第一轮最值得记录的信息

### 出没规律

- 常见出现地点
- 常见出现时段
- 是否会因为任务推进而改变位置

### 互动价值

- 能提供任务
- 能提供交易、制作或资源入口
- 能提供高价值情报

### 路线影响

- 会不会影响主线推进速度
- 会不会影响支线奖励上限
- 会不会影响结局条件

## 为什么关键 NPC 页应该尽早补

- 它能直接提升 [[动物迷城/新手入门]] 的执行效率。
- 它能帮助 [[动物迷城/任务/主线]] 和 [[动物迷城/任务/支线]] 不再写成孤立流程。
- 它还能把 [[动物迷城/地图/牢房区]]、[[动物迷城/地图/工坊]] 这类地点的价值解释清楚。

## 建议的补充顺序

1. 先写最早接触到、回报最稳定的 NPC
2. 再写和主线锁点强关联的 NPC
3. 最后再补隐藏路线或结局相关角色

## 继续阅读

- [[动物迷城/角色图鉴]]
- [[动物迷城/任务/主线]]
- [[动物迷城/任务/支线]]
- [[动物迷城/地图/牢房区]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/角色/关键 NPC

关键 NPC 页的重点不是把所有角色一次写全，而是先筛出“最值得优先记录的人”。
只要一个角色同时影响主线、资源循环、关键地点或结局路线，它就值得先进入这个页面。

## 什么样的角色算关键 NPC

- 能稳定提供主线线索的人
- 能改变日常收益结构的人
- 会决定阵营态度或路线分歧的人
- 在固定时段、固定地点反复出现的人

## 第一轮最值得记录的信息

### 出没规律

- 常见出现地点
- 常见出现时段
- 是否会因为任务推进而改变位置

### 互动价值

- 能提供任务
- 能提供交易、制作或资源入口
- 能提供高价值情报

### 路线影响

- 会不会影响主线推进速度
- 会不会影响支线奖励上限
- 会不会影响结局条件

## 为什么关键 NPC 页应该尽早补

- 它能直接提升 <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a> 的执行效率。
- 它能帮助 <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a> 和 <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a> 不再写成孤立流程。
- 它还能把 <a class="wiki-link" href="/entries/animal-town-map-cell-block" data-router-link="true">动物迷城/地图/牢房区</a>、<a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a> 这类地点的价值解释清楚。

## 建议的补充顺序

1. 先写最早接触到、回报最稳定的 NPC
2. 再写和主线锁点强关联的 NPC
3. 最后再补隐藏路线或结局相关角色

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a>
- <a class="wiki-link" href="/entries/animal-town-map-cell-block" data-router-link="true">动物迷城/地图/牢房区</a></pre>
$html$
    ),
    (
        'animal-town-map-workshop',
        '动物迷城工坊页首批实装版，先整理功能定位、资源转化价值与和制作系统的关系。',
        $markdown$
# 动物迷城/地图/工坊

工坊页最重要的不是描述“长什么样”，而是说明它为什么会成为中前期反复回访的功能地点。
如果牢房区代表观察和接触，那么工坊更像是资源转化和能力兑现的场所。

## 工坊的页面定位

- 回答这里能做什么
- 回答什么时候值得来
- 回答它和哪些任务、技能、道具系统强关联

## 第一轮建议先写的内容

### 功能入口

- 是否能制作
- 是否能加工资源
- 是否能触发特殊互动或特殊任务

### 时间价值

- 哪些时段来收益更高
- 哪些情况下应该优先来工坊而不是探索新区域
- 是否会因为主线推进而开放更多功能

### 关联系统

- [[动物迷城/技能/制作技能]]
- [[动物迷城/道具/资源]]
- [[动物迷城/任务/支线]]

## 为什么工坊值得单独成页

- 它通常承接“资源 -> 制作 -> 收益”这条稳定循环。
- 它会让 [[动物迷城/核心机制]] 里的资源利用逻辑落到具体地点上。
- 它也常常是某些支线任务真正开始变得有价值的地方。

## 推荐的补页方向

- 先记录最常见的制作或加工用途
- 再补能在这里遇到的关键角色
- 最后补和特殊路线或隐藏收益有关的细节

## 继续阅读

- [[动物迷城/地图总览]]
- [[动物迷城/核心机制]]
- [[动物迷城/道具/资源]]
- [[动物迷城/技能/制作技能]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/地图/工坊

工坊页最重要的不是描述“长什么样”，而是说明它为什么会成为中前期反复回访的功能地点。
如果牢房区代表观察和接触，那么工坊更像是资源转化和能力兑现的场所。

## 工坊的页面定位

- 回答这里能做什么
- 回答什么时候值得来
- 回答它和哪些任务、技能、道具系统强关联

## 第一轮建议先写的内容

### 功能入口

- 是否能制作
- 是否能加工资源
- 是否能触发特殊互动或特殊任务

### 时间价值

- 哪些时段来收益更高
- 哪些情况下应该优先来工坊而不是探索新区域
- 是否会因为主线推进而开放更多功能

### 关联系统

- <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a>
- <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a>

## 为什么工坊值得单独成页

- 它通常承接“资源 -&gt; 制作 -&gt; 收益”这条稳定循环。
- 它会让 <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a> 里的资源利用逻辑落到具体地点上。
- 它也常常是某些支线任务真正开始变得有价值的地方。

## 推荐的补页方向

- 先记录最常见的制作或加工用途
- 再补能在这里遇到的关键角色
- 最后补和特殊路线或隐藏收益有关的细节

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a>
- <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a></pre>
$html$
    ),
    (
        'animal-town-quest-sidequests',
        '动物迷城支线任务页首批实装版，先整理支线价值、优先级判断与和资源循环的关系。',
        $markdown$
# 动物迷城/任务/支线

支线页最容易犯的错误，就是把它写成“所有可选任务清单”。
更有用的做法，是先区分哪些支线提供稳定收益，哪些支线推动人物关系，哪些支线会反向影响主线或结局。

## 支线任务的三种核心价值

### 收益型

- 提供稳定资源
- 提供交易入口
- 提供制作素材或能力成长

### 关系型

- 拉近关键 NPC 关系
- 解锁额外对话、地点或帮助
- 改变阵营态度

### 路线型

- 影响主线推进节奏
- 影响隐藏路线或结局条件
- 影响某些高价值地点的开放顺序

## 第一轮建议怎么记

1. 先记“为什么值得做”
2. 再记“什么时候做最划算”
3. 最后再补“完整流程”

## 当前最值得优先补的支线信息

- 会打开 [[动物迷城/地图/工坊]] 或强化其收益的支线
- 会把 [[动物迷城/角色/关键 NPC]] 变成稳定资源来源的支线
- 会和 [[动物迷城/任务/主线]] 互相卡位的支线

## 为什么支线页不能后补太晚

- 如果支线信息缺失，很多“资源从哪来”的问题就会散落在地图页和角色页里。
- 如果支线奖励不被记录，玩家很难判断当前时段该跑主线还是该经营收益。
- 支线页越早建立，后续结局和阵营页越容易整理。

## 继续阅读

- [[动物迷城/任务攻略]]
- [[动物迷城/任务/主线]]
- [[动物迷城/角色/关键 NPC]]
- [[动物迷城/地图/工坊]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/任务/支线

支线页最容易犯的错误，就是把它写成“所有可选任务清单”。
更有用的做法，是先区分哪些支线提供稳定收益，哪些支线推动人物关系，哪些支线会反向影响主线或结局。

## 支线任务的三种核心价值

### 收益型

- 提供稳定资源
- 提供交易入口
- 提供制作素材或能力成长

### 关系型

- 拉近关键 NPC 关系
- 解锁额外对话、地点或帮助
- 改变阵营态度

### 路线型

- 影响主线推进节奏
- 影响隐藏路线或结局条件
- 影响某些高价值地点的开放顺序

## 第一轮建议怎么记

1. 先记“为什么值得做”
2. 再记“什么时候做最划算”
3. 最后再补“完整流程”

## 当前最值得优先补的支线信息

- 会打开 <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a> 或强化其收益的支线
- 会把 <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a> 变成稳定资源来源的支线
- 会和 <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a> 互相卡位的支线

## 为什么支线页不能后补太晚

- 如果支线信息缺失，很多“资源从哪来”的问题就会散落在地图页和角色页里。
- 如果支线奖励不被记录，玩家很难判断当前时段该跑主线还是该经营收益。
- 支线页越早建立，后续结局和阵营页越容易整理。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a></pre>
$html$
    );

    update entry_version version
    set summary = seed.summary,
        content_markdown = seed.content_markdown,
        content_html = seed.content_html
    from entry e
    join tmp_animal_town_third_batch_content seed
      on seed.entry_slug = e.slug
    where version.id = e.current_version_id;

    update entry e
    set updated_at = current_timestamp
    from tmp_animal_town_third_batch_content seed
    where e.slug = seed.entry_slug;

    insert into wiki_category (name, slug, created_at, updated_at)
    values
        ('动物迷城', 'animal-town', current_timestamp, current_timestamp),
        ('角色', 'character', current_timestamp, current_timestamp),
        ('地图', 'map', current_timestamp, current_timestamp),
        ('任务', 'quest', current_timestamp, current_timestamp)
    on conflict (name) do update
        set updated_at = excluded.updated_at;

    delete from entry_category
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-character-key-npc',
            'animal-town-map-workshop',
            'animal-town-quest-sidequests'
        )
    );

    insert into entry_category (entry_id, category_id, created_at)
    select
        e.id,
        c.id,
        current_timestamp
    from (
        values
            ('animal-town-character-key-npc', '动物迷城'),
            ('animal-town-character-key-npc', '角色'),
            ('animal-town-map-workshop', '动物迷城'),
            ('animal-town-map-workshop', '地图'),
            ('animal-town-quest-sidequests', '动物迷城'),
            ('animal-town-quest-sidequests', '任务')
    ) as mapping(entry_slug, category_name)
    join entry e on e.slug = mapping.entry_slug
    join wiki_category c on c.name = mapping.category_name
    on conflict (entry_id, category_id) do nothing;

    delete from entry_link
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-character-key-npc',
            'animal-town-map-workshop',
            'animal-town-quest-sidequests'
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
            ('animal-town-character-key-npc', '动物迷城/新手入门'),
            ('animal-town-character-key-npc', '动物迷城/任务/主线'),
            ('animal-town-character-key-npc', '动物迷城/任务/支线'),
            ('animal-town-character-key-npc', '动物迷城/地图/牢房区'),
            ('animal-town-character-key-npc', '动物迷城/地图/工坊'),
            ('animal-town-character-key-npc', '动物迷城/角色图鉴'),
            ('animal-town-map-workshop', '动物迷城/地图总览'),
            ('animal-town-map-workshop', '动物迷城/核心机制'),
            ('animal-town-map-workshop', '动物迷城/道具/资源'),
            ('animal-town-map-workshop', '动物迷城/技能/制作技能'),
            ('animal-town-map-workshop', '动物迷城/任务/支线'),
            ('animal-town-quest-sidequests', '动物迷城/任务攻略'),
            ('animal-town-quest-sidequests', '动物迷城/任务/主线'),
            ('animal-town-quest-sidequests', '动物迷城/角色/关键 NPC'),
            ('animal-town-quest-sidequests', '动物迷城/地图/工坊')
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
        '首批真实内容补全（第三轮）',
        current_timestamp
    from entry e
    where e.slug in (
        'animal-town-character-key-npc',
        'animal-town-map-workshop',
        'animal-town-quest-sidequests'
    )
    and not exists (
        select 1
        from entry_audit_log log
        where log.entry_id = e.id
          and log.version_id = e.current_version_id
          and log.action = 'UPDATE'
          and log.remark = '首批真实内容补全（第三轮）'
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
    'animal-town-character-key-npc',
    'animal-town-map-workshop',
    'animal-town-quest-sidequests'
)
order by e.slug;
