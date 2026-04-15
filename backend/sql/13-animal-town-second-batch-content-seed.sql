-- 说明：
-- 1. 这个脚本用于给“动物迷城”的第二批核心子页补充第一轮可读内容。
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

    create temporary table tmp_animal_town_second_batch_content (
        entry_slug         varchar(200),
        summary            varchar(500),
        content_markdown   text,
        content_html       text
    ) on commit drop;

    insert into tmp_animal_town_second_batch_content (entry_slug, summary, content_markdown, content_html)
    values
    (
        'animal-town-character-protagonist',
        '动物迷城主角页首批实装版，先整理主角定位、开局优势与和主线的关系。',
        $markdown$
# 动物迷城/角色/主角

主角页的价值不在于单纯写“基础属性”，而在于说明主角为什么是整个专题的视角中心。
第一轮内容建议围绕开局能力、成长方向和主线驱动来整理。

## 角色定位

- 主角既是行动执行者，也是绝大多数情报、关系和路线变化的承接点。
- 很多看似独立的系统，最后都会回到主角的时间分配和资源分配上。
- 所以主角页最好同时回链到机制、任务、地图和技能页。

## 开局阶段最重要的优势

- 可以最快建立“地点 -> 时间段 -> 事件”的个人记录。
- 能最早验证哪些任务值得优先推进。
- 能通过有限资源测试不同路线的收益差异。

## 建议优先记录的内容

### 基础面

- 开局处境
- 初始可接触区域
- 初始接触角色
- 第一阶段主要目标

### 成长面

- 哪些能力在前期最容易形成稳定收益
- 哪些能力是中期路线的门槛
- 哪些关系经营回报最高

### 路线面

- 主线强绑定的节点
- 会明显改变玩法体验的抉择
- 与结局或阵营相关的长期影响

## 和其他词条的关系

- [[动物迷城/新手入门]]：解释主角前几天应该怎么走。
- [[动物迷城/核心机制]]：解释主角为什么要优先经营某些能力。
- [[动物迷城/任务/主线]]：解释主角在每个阶段的推进职责。
- [[动物迷城/技能总览]]：解释主角成长的能力来源。

## 当前最适合继续补的方向

- 把主角在前三天的行动建议和新手页互相对照。
- 把主线前几段的关键节点补到任务页。
- 把主角最常驻留的地点补到地图页。
- 把主角最常接触的关键人物补到角色图鉴或关键 NPC 页。

## 继续阅读

- [[动物迷城/角色图鉴]]
- [[动物迷城/新手入门]]
- [[动物迷城/核心机制]]
- [[动物迷城/任务/主线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/角色/主角

主角页的价值不在于单纯写“基础属性”，而在于说明主角为什么是整个专题的视角中心。
第一轮内容建议围绕开局能力、成长方向和主线驱动来整理。

## 角色定位

- 主角既是行动执行者，也是绝大多数情报、关系和路线变化的承接点。
- 很多看似独立的系统，最后都会回到主角的时间分配和资源分配上。
- 所以主角页最好同时回链到机制、任务、地图和技能页。

## 开局阶段最重要的优势

- 可以最快建立“地点 -&gt; 时间段 -&gt; 事件”的个人记录。
- 能最早验证哪些任务值得优先推进。
- 能通过有限资源测试不同路线的收益差异。

## 建议优先记录的内容

### 基础面

- 开局处境
- 初始可接触区域
- 初始接触角色
- 第一阶段主要目标

### 成长面

- 哪些能力在前期最容易形成稳定收益
- 哪些能力是中期路线的门槛
- 哪些关系经营回报最高

### 路线面

- 主线强绑定的节点
- 会明显改变玩法体验的抉择
- 与结局或阵营相关的长期影响

## 和其他词条的关系

- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>：解释主角前几天应该怎么走。
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>：解释主角为什么要优先经营某些能力。
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>：解释主角在每个阶段的推进职责。
- <a class="wiki-link" href="/entries/animal-town-skills" data-router-link="true">动物迷城/技能总览</a>：解释主角成长的能力来源。

## 当前最适合继续补的方向

- 把主角在前三天的行动建议和新手页互相对照。
- 把主线前几段的关键节点补到任务页。
- 把主角最常驻留的地点补到地图页。
- 把主角最常接触的关键人物补到角色图鉴或关键 NPC 页。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a></pre>
$html$
    ),
    (
        'animal-town-map-cell-block',
        '动物迷城牢房区页首批实装版，整理区域作用、常见事件与前期探索价值。',
        $markdown$
# 动物迷城/地图/牢房区

牢房区通常是玩家最早熟悉、也最容易低估的区域之一。
它不仅是开局活动的主要空间，也常常是角色关系、任务触发和日常节奏的交汇点。

## 区域定位

- 这是观察日常规律最合适的起点区域。
- 很多前期角色会在这里留下稳定的出没线索。
- 如果你想建立时间段观察表，牢房区通常是最先应该记录的地方。

## 第一轮最值得关注的内容

### 时间段变化

- 哪些时段适合接触角色
- 哪些时段风险更高
- 哪些时段更适合做信息整理而不是探索

### 角色分布

- 常驻角色
- 巡逻或临时出现角色
- 与主线相关的重点观察对象

### 可交互信息

- 能稳定重复触发的互动
- 与资源、任务或关系有关的事件
- 容易被忽视但后续会反复回来的线索点

## 为什么牢房区值得优先写

- 它直接影响 [[动物迷城/新手入门]] 的可执行性。
- 它决定 [[动物迷城/任务/主线]] 前几段是否顺畅。
- 它也会影响关键 NPC 的相遇效率和信息密度。

## 建议怎样继续往下拆

- 先补一版“不同时间段的区域状态变化”。
- 再补“高频出现的角色和对应任务”。
- 最后再补细节型互动点，不要一开始就陷入零散记录。

## 继续阅读

- [[动物迷城/地图总览]]
- [[动物迷城/新手入门]]
- [[动物迷城/任务/主线]]
- [[动物迷城/角色/关键 NPC]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/地图/牢房区

牢房区通常是玩家最早熟悉、也最容易低估的区域之一。
它不仅是开局活动的主要空间，也常常是角色关系、任务触发和日常节奏的交汇点。

## 区域定位

- 这是观察日常规律最合适的起点区域。
- 很多前期角色会在这里留下稳定的出没线索。
- 如果你想建立时间段观察表，牢房区通常是最先应该记录的地方。

## 第一轮最值得关注的内容

### 时间段变化

- 哪些时段适合接触角色
- 哪些时段风险更高
- 哪些时段更适合做信息整理而不是探索

### 角色分布

- 常驻角色
- 巡逻或临时出现角色
- 与主线相关的重点观察对象

### 可交互信息

- 能稳定重复触发的互动
- 与资源、任务或关系有关的事件
- 容易被忽视但后续会反复回来的线索点

## 为什么牢房区值得优先写

- 它直接影响 <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a> 的可执行性。
- 它决定 <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a> 前几段是否顺畅。
- 它也会影响关键 NPC 的相遇效率和信息密度。

## 建议怎样继续往下拆

- 先补一版“不同时间段的区域状态变化”。
- 再补“高频出现的角色和对应任务”。
- 最后再补细节型互动点，不要一开始就陷入零散记录。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a></pre>
$html$
    ),
    (
        'animal-town-quest-mainline',
        '动物迷城主线任务页首批实装版，先整理主线阶段、关键锁点与和地图角色的关系。',
        $markdown$
# 动物迷城/任务/主线

主线页的作用不是简单写流程，而是告诉读者“当前阶段到底该做什么，以及这样做会影响什么”。
第一轮先建立主线的阶段感，再逐步补任务节点细节。

## 主线应该怎样记录

建议按“阶段”而不是按零散任务名来写：

1. 开局熟悉阶段
2. 资源与关系建立阶段
3. 路线分歧出现阶段
4. 结局锁定阶段

这样做的好处是，即使你还没确认所有任务名，也能先把推进逻辑建立起来。

## 当前最值得先写的四类信息

### 触发主线的入口

- 哪个地点最早推动主线
- 哪个角色最早提供核心线索
- 哪些条件会让主线明显延后

### 阶段锁点

- 哪些节点一旦错过会影响后续路线
- 哪些节点必须在特定时段完成
- 哪些节点和结局条件直接绑定

### 强关联区域

- [[动物迷城/地图/牢房区]] 这类高频区域
- 后续会反复回访的功能型地点
- 与主线绑定的高价值事件地点

### 强关联角色

- [[动物迷城/角色/主角]]
- 关键 NPC
- 阵营代表角色

## 为什么主线页要先写

- 它是连接 [[动物迷城/新手入门]] 和 [[动物迷城/结局路线]] 的桥梁。
- 角色页和地图页里很多“有用信息”，只有放回主线语境里才知道优先级。
- 如果主线页先清晰，后面补支线和结局会快很多。

## 继续阅读

- [[动物迷城/任务攻略]]
- [[动物迷城/结局路线]]
- [[动物迷城/角色/主角]]
- [[动物迷城/地图/牢房区]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/任务/主线

主线页的作用不是简单写流程，而是告诉读者“当前阶段到底该做什么，以及这样做会影响什么”。
第一轮先建立主线的阶段感，再逐步补任务节点细节。

## 主线应该怎样记录

建议按“阶段”而不是按零散任务名来写：

1. 开局熟悉阶段
2. 资源与关系建立阶段
3. 路线分歧出现阶段
4. 结局锁定阶段

这样做的好处是，即使你还没确认所有任务名，也能先把推进逻辑建立起来。

## 当前最值得先写的四类信息

### 触发主线的入口

- 哪个地点最早推动主线
- 哪个角色最早提供核心线索
- 哪些条件会让主线明显延后

### 阶段锁点

- 哪些节点一旦错过会影响后续路线
- 哪些节点必须在特定时段完成
- 哪些节点和结局条件直接绑定

### 强关联区域

- <a class="wiki-link" href="/entries/animal-town-map-cell-block" data-router-link="true">动物迷城/地图/牢房区</a> 这类高频区域
- 后续会反复回访的功能型地点
- 与主线绑定的高价值事件地点

### 强关联角色

- <a class="wiki-link" href="/entries/animal-town-character-protagonist" data-router-link="true">动物迷城/角色/主角</a>
- 关键 NPC
- 阵营代表角色

## 为什么主线页要先写

- 它是连接 <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a> 和 <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a> 的桥梁。
- 角色页和地图页里很多“有用信息”，只有放回主线语境里才知道优先级。
- 如果主线页先清晰，后面补支线和结局会快很多。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>
- <a class="wiki-link" href="/entries/animal-town-character-protagonist" data-router-link="true">动物迷城/角色/主角</a>
- <a class="wiki-link" href="/entries/animal-town-map-cell-block" data-router-link="true">动物迷城/地图/牢房区</a></pre>
$html$
    );

    update entry_version version
    set summary = seed.summary,
        content_markdown = seed.content_markdown,
        content_html = seed.content_html
    from entry e
    join tmp_animal_town_second_batch_content seed
      on seed.entry_slug = e.slug
    where version.id = e.current_version_id;

    update entry e
    set updated_at = current_timestamp
    from tmp_animal_town_second_batch_content seed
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
            'animal-town-character-protagonist',
            'animal-town-map-cell-block',
            'animal-town-quest-mainline'
        )
    );

    insert into entry_category (entry_id, category_id, created_at)
    select
        e.id,
        c.id,
        current_timestamp
    from (
        values
            ('animal-town-character-protagonist', '动物迷城'),
            ('animal-town-character-protagonist', '角色'),
            ('animal-town-map-cell-block', '动物迷城'),
            ('animal-town-map-cell-block', '地图'),
            ('animal-town-quest-mainline', '动物迷城'),
            ('animal-town-quest-mainline', '任务')
    ) as mapping(entry_slug, category_name)
    join entry e on e.slug = mapping.entry_slug
    join wiki_category c on c.name = mapping.category_name
    on conflict (entry_id, category_id) do nothing;

    delete from entry_link
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-character-protagonist',
            'animal-town-map-cell-block',
            'animal-town-quest-mainline'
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
            ('animal-town-character-protagonist', '动物迷城/新手入门'),
            ('animal-town-character-protagonist', '动物迷城/核心机制'),
            ('animal-town-character-protagonist', '动物迷城/任务/主线'),
            ('animal-town-character-protagonist', '动物迷城/技能总览'),
            ('animal-town-character-protagonist', '动物迷城/角色图鉴'),
            ('animal-town-map-cell-block', '动物迷城/新手入门'),
            ('animal-town-map-cell-block', '动物迷城/任务/主线'),
            ('animal-town-map-cell-block', '动物迷城/地图总览'),
            ('animal-town-map-cell-block', '动物迷城/角色/关键 NPC'),
            ('animal-town-quest-mainline', '动物迷城/新手入门'),
            ('animal-town-quest-mainline', '动物迷城/结局路线'),
            ('animal-town-quest-mainline', '动物迷城/角色/主角'),
            ('animal-town-quest-mainline', '动物迷城/地图/牢房区'),
            ('animal-town-quest-mainline', '动物迷城/任务攻略')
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
        '首批真实内容补全（第二轮）',
        current_timestamp
    from entry e
    where e.slug in (
        'animal-town-character-protagonist',
        'animal-town-map-cell-block',
        'animal-town-quest-mainline'
    )
    and not exists (
        select 1
        from entry_audit_log log
        where log.entry_id = e.id
          and log.version_id = e.current_version_id
          and log.action = 'UPDATE'
          and log.remark = '首批真实内容补全（第二轮）'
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
    'animal-town-character-protagonist',
    'animal-town-map-cell-block',
    'animal-town-quest-mainline'
)
order by e.slug;
