-- 说明：
-- 1. 这个脚本用于给“动物迷城”的首批核心页补充第一轮可读内容。
-- 2. 请先执行 06-animal-town-seed.sql；如果已执行 07-animal-town-subpages-seed.sql，内部链接会更完整。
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

    create temporary table tmp_animal_town_first_batch_content (
        entry_slug         varchar(200),
        summary            varchar(500),
        content_markdown   text,
        content_html       text
    ) on commit drop;

    insert into tmp_animal_town_first_batch_content (entry_slug, summary, content_markdown, content_html)
    values
    (
        'animal-town-beginner-guide',
        '动物迷城新手入门首批实装版，聚焦开局节奏、前三天目标与常见误区。',
        $markdown$
# 动物迷城/新手入门

这篇词条面向第一次进入《动物迷城》的玩家。
首批版本的目标不是覆盖全部细节，而是帮助你在前几天建立稳定节奏，避免把时间浪费在低收益尝试上。

## 开局先理解的三件事

1. 先熟悉时间推进与日常行动上限，不要一上来把所有时段都拿去盲目探索。
2. 先确认谁能提供稳定信息、交易或任务，再决定重点接触对象。
3. 先打通一条能反复执行的资源循环，再考虑高风险路线。

## 前三天推荐目标

### 第一天

- 先把能稳定进入的安全区域走一遍，记住基础路线。
- 优先接触会引导你理解系统的入口人物或入口任务。
- 不急着挑战高风险区域，先确认哪些地点在什么时段最有价值。

### 第二天

- 开始建立“时间段 -> 地点 -> 资源/事件”的观察习惯。
- 把第一次接触到的关键角色、主线节点和功能地点记到词条里。
- 如果已经解锁制作、交易或稳定收益点，优先围绕它们补充记录。

### 第三天

- 回头整理主线推进需要的条件。
- 开始区分“必须做的任务”和“高收益但可延后”的支线。
- 根据当前掌握的信息，决定接下来优先经营关系、资源还是地图探索。

## 新手最容易踩的坑

- 只盯着单次收益，忽略了长期稳定循环。
- 太早把时间投入到高风险区域，导致主线节奏断掉。
- 见到任务就全接，结果线索分散、回报不成体系。
- 没有记录角色出没时段，回头找人时反复空跑。

## 建议的记录顺序

如果你打算一边玩一边补 Wiki，推荐按下面顺序记：

1. [[动物迷城/核心机制]]
2. [[动物迷城/地图总览]]
3. [[动物迷城/任务攻略]]
4. [[动物迷城/角色图鉴]]
5. [[动物迷城/角色/主角]]

## 继续阅读

- [[动物迷城/专题首页]]
- [[动物迷城/核心机制]]
- [[动物迷城/地图/牢房区]]
- [[动物迷城/任务/主线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/新手入门

这篇词条面向第一次进入《动物迷城》的玩家。
首批版本的目标不是覆盖全部细节，而是帮助你在前几天建立稳定节奏，避免把时间浪费在低收益尝试上。

## 开局先理解的三件事

1. 先熟悉时间推进与日常行动上限，不要一上来把所有时段都拿去盲目探索。
2. 先确认谁能提供稳定信息、交易或任务，再决定重点接触对象。
3. 先打通一条能反复执行的资源循环，再考虑高风险路线。

## 前三天推荐目标

### 第一天

- 先把能稳定进入的安全区域走一遍，记住基础路线。
- 优先接触会引导你理解系统的入口人物或入口任务。
- 不急着挑战高风险区域，先确认哪些地点在什么时段最有价值。

### 第二天

- 开始建立“时间段 -&gt; 地点 -&gt; 资源/事件”的观察习惯。
- 把第一次接触到的关键角色、主线节点和功能地点记到词条里。
- 如果已经解锁制作、交易或稳定收益点，优先围绕它们补充记录。

### 第三天

- 回头整理主线推进需要的条件。
- 开始区分“必须做的任务”和“高收益但可延后”的支线。
- 根据当前掌握的信息，决定接下来优先经营关系、资源还是地图探索。

## 新手最容易踩的坑

- 只盯着单次收益，忽略了长期稳定循环。
- 太早把时间投入到高风险区域，导致主线节奏断掉。
- 见到任务就全接，结果线索分散、回报不成体系。
- 没有记录角色出没时段，回头找人时反复空跑。

## 建议的记录顺序

如果你打算一边玩一边补 Wiki，推荐按下面顺序记：

1. <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
2. <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>
3. <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
4. <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
5. <a class="wiki-link" href="/entries/animal-town-character-protagonist" data-router-link="true">动物迷城/角色/主角</a>

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-index" data-router-link="true">动物迷城/专题首页</a>
- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-map-cell-block" data-router-link="true">动物迷城/地图/牢房区</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a></pre>
$html$
    ),
    (
        'animal-town-mechanics',
        '动物迷城核心机制首批实装版，整理时间推进、属性判定、关系与任务结局联动。',
        $markdown$
# 动物迷城/核心机制

这篇词条负责解释《动物迷城》的“底层规则”。
如果你后续要补角色、任务、地图或结局页，建议先把这里当作总说明页。

## 时间推进与日常节奏

- 游戏体验明显围绕“时段安排”展开，很多地点、角色和事件都与时间有关。
- 与其追求单次跑图最大化，不如先建立稳定的每日循环。
- 当某条主线要求你在特定时段去某个地点时，最好立刻在相关词条里补充时段信息。

## 属性与判定

- 现阶段可以把属性理解为“你能否稳定通过某类挑战”的门槛。
- 角色页、任务页和地图页里出现的判定要求，建议统一回链到这里解释。
- 当你发现某个事件高度依赖某项能力时，优先补在对应技能或角色页，而不是零散写在单一任务里。

## 关系与阵营

- 角色关系不仅影响对话和任务触发，也会影响可获得的信息密度。
- 阵营关系更适合单独整理成长期观察页，而不是只写在角色介绍里。
- 如果一个角色同时关联主线、交易和结局，建议把它视为高优先级记录对象。

## 地图、资源与制作

- 地图页负责回答“哪里能去”，机制页负责回答“为什么值得去”。
- 当某个地点兼具资源产出、角色交互和任务推进三种价值时，它通常是关键节点。
- 制作、交易、资源循环建议拆分到系统页，但这里要保留总体说明与入口链接。

## 任务与结局的联动

- 主线推进决定很多结局的上限，支线则常常决定路线分歧的细节。
- 某些看似普通的选择，后期可能会回流到阵营立场或结局条件里。
- 所以任务页除了写流程，也要写“影响哪些角色、哪些路线、哪些结局”。

## 建议如何继续拆分

- [[动物迷城/技能总览]]：负责承接能力成长与判定来源。
- [[动物迷城/阵营关系]]：负责承接关系网络和对立结构。
- [[动物迷城/地图总览]]：负责承接时间段与区域价值。
- [[动物迷城/结局路线]]：负责承接机制在最终路线上的体现。

## 继续阅读

- [[动物迷城/新手入门]]
- [[动物迷城/任务攻略]]
- [[动物迷城/技能总览]]
- [[动物迷城/阵营关系]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/核心机制

这篇词条负责解释《动物迷城》的“底层规则”。
如果你后续要补角色、任务、地图或结局页，建议先把这里当作总说明页。

## 时间推进与日常节奏

- 游戏体验明显围绕“时段安排”展开，很多地点、角色和事件都与时间有关。
- 与其追求单次跑图最大化，不如先建立稳定的每日循环。
- 当某条主线要求你在特定时段去某个地点时，最好立刻在相关词条里补充时段信息。

## 属性与判定

- 现阶段可以把属性理解为“你能否稳定通过某类挑战”的门槛。
- 角色页、任务页和地图页里出现的判定要求，建议统一回链到这里解释。
- 当你发现某个事件高度依赖某项能力时，优先补在对应技能或角色页，而不是零散写在单一任务里。

## 关系与阵营

- 角色关系不仅影响对话和任务触发，也会影响可获得的信息密度。
- 阵营关系更适合单独整理成长期观察页，而不是只写在角色介绍里。
- 如果一个角色同时关联主线、交易和结局，建议把它视为高优先级记录对象。

## 地图、资源与制作

- 地图页负责回答“哪里能去”，机制页负责回答“为什么值得去”。
- 当某个地点兼具资源产出、角色交互和任务推进三种价值时，它通常是关键节点。
- 制作、交易、资源循环建议拆分到系统页，但这里要保留总体说明与入口链接。

## 任务与结局的联动

- 主线推进决定很多结局的上限，支线则常常决定路线分歧的细节。
- 某些看似普通的选择，后期可能会回流到阵营立场或结局条件里。
- 所以任务页除了写流程，也要写“影响哪些角色、哪些路线、哪些结局”。

## 建议如何继续拆分

- <a class="wiki-link" href="/entries/animal-town-skills" data-router-link="true">动物迷城/技能总览</a>：负责承接能力成长与判定来源。
- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a>：负责承接关系网络和对立结构。
- <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>：负责承接时间段与区域价值。
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>：负责承接机制在最终路线上的体现。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a>
- <a class="wiki-link" href="/entries/animal-town-quests" data-router-link="true">动物迷城/任务攻略</a>
- <a class="wiki-link" href="/entries/animal-town-skills" data-router-link="true">动物迷城/技能总览</a>
- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a></pre>
$html$
    ),
    (
        'animal-town-quests',
        '动物迷城任务攻略首批实装版，先梳理主线、支线、任务分层与记录方法。',
        $markdown$
# 动物迷城/任务攻略

这篇词条先把任务系统整理成“可继续扩展的目录页”。
第一轮不追求写全所有任务，而是先回答三个问题：哪些任务必须优先做、哪些任务提供稳定收益、哪些任务会影响路线与结局。

## 任务的三种优先级

### 1. 解锁型任务

- 这类任务通常负责打开新区域、新角色或新系统。
- 当你发现某个任务完成后明显改变了日常循环，它就值得优先记录。

### 2. 收益型任务

- 这类任务提供资源、交易、关系或能力成长的稳定回报。
- 如果收益能重复兑现，就应该和地图、角色、道具页一起联动记录。

### 3. 路线型任务

- 这类任务会改变阵营立场、角色关系或者结局去向。
- 它们未必最早出现，但往往决定中后期的路线价值。

## 推荐阅读顺序

如果你是第一次补任务数据，建议按下面顺序做：

1. [[动物迷城/任务/主线]]
2. [[动物迷城/任务/支线]]
3. [[动物迷城/结局路线]]
4. [[动物迷城/角色图鉴]]
5. [[动物迷城/地图总览]]

## 任务页最少要记录什么

每个具体任务页，至少写清楚这四项：

- 触发条件
- 关键节点
- 失败或错过条件
- 影响到的角色、地图或结局

## 当前最值得优先补的任务信息

- 能解锁新区域的主线任务
- 能建立稳定收益循环的支线任务
- 会改变阵营态度的关键任务
- 与隐藏或高价值结局有关的锁定节点

## 常见卡点

- 只写“怎么做”，不写“为什么现在做”。
- 忽略任务之间的前置关系，导致后续补页时无法串起来。
- 没有在角色页和地图页中回链任务名，最后任务信息变成孤岛。

## 继续阅读

- [[动物迷城/任务/主线]]
- [[动物迷城/任务/支线]]
- [[动物迷城/结局路线]]
- [[动物迷城/角色/关键 NPC]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/任务攻略

这篇词条先把任务系统整理成“可继续扩展的目录页”。
第一轮不追求写全所有任务，而是先回答三个问题：哪些任务必须优先做、哪些任务提供稳定收益、哪些任务会影响路线与结局。

## 任务的三种优先级

### 1. 解锁型任务

- 这类任务通常负责打开新区域、新角色或新系统。
- 当你发现某个任务完成后明显改变了日常循环，它就值得优先记录。

### 2. 收益型任务

- 这类任务提供资源、交易、关系或能力成长的稳定回报。
- 如果收益能重复兑现，就应该和地图、角色、道具页一起联动记录。

### 3. 路线型任务

- 这类任务会改变阵营立场、角色关系或者结局去向。
- 它们未必最早出现，但往往决定中后期的路线价值。

## 推荐阅读顺序

如果你是第一次补任务数据，建议按下面顺序做：

1. <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
2. <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a>
3. <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>
4. <a class="wiki-link" href="/entries/animal-town-characters" data-router-link="true">动物迷城/角色图鉴</a>
5. <a class="wiki-link" href="/entries/animal-town-maps" data-router-link="true">动物迷城/地图总览</a>

## 任务页最少要记录什么

每个具体任务页，至少写清楚这四项：

- 触发条件
- 关键节点
- 失败或错过条件
- 影响到的角色、地图或结局

## 当前最值得优先补的任务信息

- 能解锁新区域的主线任务
- 能建立稳定收益循环的支线任务
- 会改变阵营态度的关键任务
- 与隐藏或高价值结局有关的锁定节点

## 常见卡点

- 只写“怎么做”，不写“为什么现在做”。
- 忽略任务之间的前置关系，导致后续补页时无法串起来。
- 没有在角色页和地图页中回链任务名，最后任务信息变成孤岛。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a></pre>
$html$
    );

    update entry_version version
    set summary = seed.summary,
        content_markdown = seed.content_markdown,
        content_html = seed.content_html
    from entry e
    join tmp_animal_town_first_batch_content seed
      on seed.entry_slug = e.slug
    where version.id = e.current_version_id;

    update entry e
    set updated_at = current_timestamp
    from tmp_animal_town_first_batch_content seed
    where e.slug = seed.entry_slug;

    insert into wiki_category (name, slug, created_at, updated_at)
    values
        ('动物迷城', 'animal-town', current_timestamp, current_timestamp),
        ('指南', 'guide', current_timestamp, current_timestamp),
        ('机制', 'mechanic', current_timestamp, current_timestamp),
        ('任务', 'quest', current_timestamp, current_timestamp)
    on conflict (name) do update
        set updated_at = excluded.updated_at;

    delete from entry_category
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-beginner-guide',
            'animal-town-mechanics',
            'animal-town-quests'
        )
    );

    insert into entry_category (entry_id, category_id, created_at)
    select
        e.id,
        c.id,
        current_timestamp
    from (
        values
            ('animal-town-beginner-guide', '动物迷城'),
            ('animal-town-beginner-guide', '指南'),
            ('animal-town-mechanics', '动物迷城'),
            ('animal-town-mechanics', '机制'),
            ('animal-town-quests', '动物迷城'),
            ('animal-town-quests', '任务')
    ) as mapping(entry_slug, category_name)
    join entry e on e.slug = mapping.entry_slug
    join wiki_category c on c.name = mapping.category_name
    on conflict (entry_id, category_id) do nothing;

    delete from entry_link
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-beginner-guide',
            'animal-town-mechanics',
            'animal-town-quests'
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
            ('animal-town-beginner-guide', '动物迷城/核心机制'),
            ('animal-town-beginner-guide', '动物迷城/地图总览'),
            ('animal-town-beginner-guide', '动物迷城/任务攻略'),
            ('animal-town-beginner-guide', '动物迷城/角色图鉴'),
            ('animal-town-beginner-guide', '动物迷城/角色/主角'),
            ('animal-town-beginner-guide', '动物迷城/专题首页'),
            ('animal-town-beginner-guide', '动物迷城/地图/牢房区'),
            ('animal-town-beginner-guide', '动物迷城/任务/主线'),
            ('animal-town-mechanics', '动物迷城/技能总览'),
            ('animal-town-mechanics', '动物迷城/阵营关系'),
            ('animal-town-mechanics', '动物迷城/地图总览'),
            ('animal-town-mechanics', '动物迷城/结局路线'),
            ('animal-town-mechanics', '动物迷城/新手入门'),
            ('animal-town-mechanics', '动物迷城/任务攻略'),
            ('animal-town-quests', '动物迷城/任务/主线'),
            ('animal-town-quests', '动物迷城/任务/支线'),
            ('animal-town-quests', '动物迷城/结局路线'),
            ('animal-town-quests', '动物迷城/角色图鉴'),
            ('animal-town-quests', '动物迷城/地图总览'),
            ('animal-town-quests', '动物迷城/角色/关键 NPC')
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
        '首批真实内容补全（第一轮）',
        current_timestamp
    from entry e
    where e.slug in (
        'animal-town-beginner-guide',
        'animal-town-mechanics',
        'animal-town-quests'
    )
    and not exists (
        select 1
        from entry_audit_log log
        where log.entry_id = e.id
          and log.version_id = e.current_version_id
          and log.action = 'UPDATE'
          and log.remark = '首批真实内容补全（第一轮）'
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
    'animal-town-beginner-guide',
    'animal-town-mechanics',
    'animal-town-quests'
)
order by e.slug;
