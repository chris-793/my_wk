-- 说明：
-- 1. 这个脚本用于给“动物迷城”的第四批系统总览页补充第一轮可读内容。
-- 2. 请先执行 06-animal-town-seed.sql；如果已执行 09 / 10，相关系统回链会更完整。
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

    create temporary table tmp_animal_town_fourth_batch_content (
        entry_slug         varchar(200),
        summary            varchar(500),
        content_markdown   text,
        content_html       text
    ) on commit drop;

    insert into tmp_animal_town_fourth_batch_content (entry_slug, summary, content_markdown, content_html)
    values
    (
        'animal-town-endings',
        '动物迷城结局路线页首批实装版，先整理结局分类、前置思路与和主线阵营的关系。',
        $markdown$
# 动物迷城/结局路线

结局页的重点不是提前把所有结果剧透完，而是先告诉读者“哪些因素会长期影响最终走向”。
这样做的价值是，玩家在前中期做记录时，就知道哪些选择值得特别标记。

## 结局页应该优先回答什么

- 哪几类结局最值得区分
- 哪些选择会在中后期回流为结局条件
- 哪些主线、支线、阵营变化会决定路线分岔

## 第一轮建议先按这三层来写

### 1. 结局大类

- 稳定通关型
- 阵营倾斜型
- 隐藏条件型

### 2. 常见影响因子

- [[动物迷城/任务/主线]] 的阶段推进
- [[动物迷城/任务/支线]] 的关键完成情况
- [[动物迷城/阵营关系]] 的立场变化
- [[动物迷城/角色/关键 NPC]] 的关系结果

### 3. 建议读者记录的线索

- 明显改变路线的重大选择
- 会锁死部分内容的节点
- 与特定人物或阵营强绑定的决定

## 为什么结局页现在就值得补

- 它会反向定义前面很多词条里“什么信息最重要”。
- 如果没有结局视角，主线和支线页很容易只剩流程，没有长期价值判断。
- 阵营页和关键 NPC 页里的很多内容，也需要靠这里串成完整路线。

## 继续阅读

- [[动物迷城/任务/主线]]
- [[动物迷城/任务/支线]]
- [[动物迷城/阵营关系]]
- [[动物迷城/角色/关键 NPC]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/结局路线

结局页的重点不是提前把所有结果剧透完，而是先告诉读者“哪些因素会长期影响最终走向”。
这样做的价值是，玩家在前中期做记录时，就知道哪些选择值得特别标记。

## 结局页应该优先回答什么

- 哪几类结局最值得区分
- 哪些选择会在中后期回流为结局条件
- 哪些主线、支线、阵营变化会决定路线分岔

## 第一轮建议先按这三层来写

### 1. 结局大类

- 稳定通关型
- 阵营倾斜型
- 隐藏条件型

### 2. 常见影响因子

- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a> 的阶段推进
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a> 的关键完成情况
- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a> 的立场变化
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a> 的关系结果

### 3. 建议读者记录的线索

- 明显改变路线的重大选择
- 会锁死部分内容的节点
- 与特定人物或阵营强绑定的决定

## 为什么结局页现在就值得补

- 它会反向定义前面很多词条里“什么信息最重要”。
- 如果没有结局视角，主线和支线页很容易只剩流程，没有长期价值判断。
- 阵营页和关键 NPC 页里的很多内容，也需要靠这里串成完整路线。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a>
- <a class="wiki-link" href="/entries/animal-town-factions" data-router-link="true">动物迷城/阵营关系</a>
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a></pre>
$html$
    ),
    (
        'animal-town-skills',
        '动物迷城技能总览页首批实装版，先整理技能分层、成长用途与和任务地图的关系。',
        $markdown$
# 动物迷城/技能总览

技能页不只是“技能名目录”，更重要的是解释哪些技能决定前期效率，哪些技能影响中后期路线。
只要这个总览页结构清楚，后面补具体技能就会顺很多。

## 技能总览页应该怎么组织

建议先按用途分层，而不是按零碎技能逐条堆：

1. [[动物迷城/技能/基础技能]]
2. [[动物迷城/技能/特殊技能]]
3. [[动物迷城/技能/制作技能]]

## 第一轮最值得讲清楚的三件事

### 技能为什么重要

- 影响任务判定成功率
- 影响资源获取与制作收益
- 影响某些隐藏路线或特殊事件的开启

### 技能和哪些页面要联动

- [[动物迷城/核心机制]]
- [[动物迷城/角色/主角]]
- [[动物迷城/地图/工坊]]
- [[动物迷城/任务/主线]]

### 读者最该记录什么

- 哪些技能前期投入回报最高
- 哪些技能会成为中期门槛
- 哪些技能只在特定路线下特别强

## 为什么技能总览现在要补

- 它能把“判定”“制作”“路线分歧”这些散在别页里的概念统一起来。
- 没有技能总览时，地图页和任务页很容易只写现象，不写原因。
- 它还能帮助后面具体技能页决定优先补哪些内容。

## 继续阅读

- [[动物迷城/核心机制]]
- [[动物迷城/技能/基础技能]]
- [[动物迷城/技能/特殊技能]]
- [[动物迷城/技能/制作技能]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/技能总览

技能页不只是“技能名目录”，更重要的是解释哪些技能决定前期效率，哪些技能影响中后期路线。
只要这个总览页结构清楚，后面补具体技能就会顺很多。

## 技能总览页应该怎么组织

建议先按用途分层，而不是按零碎技能逐条堆：

1. <a class="wiki-link" href="/entries/animal-town-skill-basic" data-router-link="true">动物迷城/技能/基础技能</a>
2. <a class="wiki-link" href="/entries/animal-town-skill-special" data-router-link="true">动物迷城/技能/特殊技能</a>
3. <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a>

## 第一轮最值得讲清楚的三件事

### 技能为什么重要

- 影响任务判定成功率
- 影响资源获取与制作收益
- 影响某些隐藏路线或特殊事件的开启

### 技能和哪些页面要联动

- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-character-protagonist" data-router-link="true">动物迷城/角色/主角</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>

### 读者最该记录什么

- 哪些技能前期投入回报最高
- 哪些技能会成为中期门槛
- 哪些技能只在特定路线下特别强

## 为什么技能总览现在要补

- 它能把“判定”“制作”“路线分歧”这些散在别页里的概念统一起来。
- 没有技能总览时，地图页和任务页很容易只写现象，不写原因。
- 它还能帮助后面具体技能页决定优先补哪些内容。

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-mechanics" data-router-link="true">动物迷城/核心机制</a>
- <a class="wiki-link" href="/entries/animal-town-skill-basic" data-router-link="true">动物迷城/技能/基础技能</a>
- <a class="wiki-link" href="/entries/animal-town-skill-special" data-router-link="true">动物迷城/技能/特殊技能</a>
- <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a></pre>
$html$
    ),
    (
        'animal-town-factions',
        '动物迷城阵营关系页首批实装版，先整理主要阵营、立场变化与和结局路线的关联。',
        $markdown$
# 动物迷城/阵营关系

阵营页的作用，是把人物关系从“单个角色好感”提升到“整体立场变化”来理解。
很多看似分散的冲突、帮助和路线差异，最终都会在这里汇合。

## 阵营页第一轮应该先写什么

### 主要阵营

- [[动物迷城/阵营/囚犯]]
- [[动物迷城/阵营/狱警]]
- [[动物迷城/阵营/商人]]

### 影响立场变化的来源

- [[动物迷城/任务/主线]] 的关键选择
- [[动物迷城/任务/支线]] 的长期经营结果
- [[动物迷城/角色/关键 NPC]] 的关系变化

### 和结局的关系

- 哪些阵营倾向会锁定部分结局
- 哪些阵营只是影响过程，不一定影响最终结果
- 哪些阵营关系会改变关键地点或关键人物的互动方式

## 为什么阵营页值得尽早补

- 它能解释“为什么相同任务在不同路线里价值不同”。
- 它能把关键 NPC、主线节点和结局条件整合到同一个视角下。
- 后面如果要补更细的路线分析，这页会成为核心中转站。

## 建议的补充顺序

1. 先写阵营之间的大方向冲突
2. 再写会明显改变立场的选择
3. 最后再补隐藏关系和边缘势力

## 继续阅读

- [[动物迷城/角色/关键 NPC]]
- [[动物迷城/任务/主线]]
- [[动物迷城/结局路线]]
- [[动物迷城/阵营/狱警]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/阵营关系

阵营页的作用，是把人物关系从“单个角色好感”提升到“整体立场变化”来理解。
很多看似分散的冲突、帮助和路线差异，最终都会在这里汇合。

## 阵营页第一轮应该先写什么

### 主要阵营

- <a class="wiki-link" href="/entries/animal-town-faction-prisoners" data-router-link="true">动物迷城/阵营/囚犯</a>
- <a class="wiki-link" href="/entries/animal-town-faction-guards" data-router-link="true">动物迷城/阵营/狱警</a>
- <a class="wiki-link" href="/entries/animal-town-faction-merchants" data-router-link="true">动物迷城/阵营/商人</a>

### 影响立场变化的来源

- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a> 的关键选择
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a> 的长期经营结果
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a> 的关系变化

### 和结局的关系

- 哪些阵营倾向会锁定部分结局
- 哪些阵营只是影响过程，不一定影响最终结果
- 哪些阵营关系会改变关键地点或关键人物的互动方式

## 为什么阵营页值得尽早补

- 它能解释“为什么相同任务在不同路线里价值不同”。
- 它能把关键 NPC、主线节点和结局条件整合到同一个视角下。
- 后面如果要补更细的路线分析，这页会成为核心中转站。

## 建议的补充顺序

1. 先写阵营之间的大方向冲突
2. 再写会明显改变立场的选择
3. 最后再补隐藏关系和边缘势力

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>
- <a class="wiki-link" href="/entries/animal-town-faction-guards" data-router-link="true">动物迷城/阵营/狱警</a></pre>
$html$
    );

    update entry_version version
    set summary = seed.summary,
        content_markdown = seed.content_markdown,
        content_html = seed.content_html
    from entry e
    join tmp_animal_town_fourth_batch_content seed
      on seed.entry_slug = e.slug
    where version.id = e.current_version_id;

    update entry e
    set updated_at = current_timestamp
    from tmp_animal_town_fourth_batch_content seed
    where e.slug = seed.entry_slug;

    insert into wiki_category (name, slug, created_at, updated_at)
    values
        ('动物迷城', 'animal-town', current_timestamp, current_timestamp),
        ('结局', 'ending', current_timestamp, current_timestamp),
        ('技能', 'skill', current_timestamp, current_timestamp),
        ('阵营', 'faction', current_timestamp, current_timestamp)
    on conflict (name) do update
        set updated_at = excluded.updated_at;

    delete from entry_category
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-endings',
            'animal-town-skills',
            'animal-town-factions'
        )
    );

    insert into entry_category (entry_id, category_id, created_at)
    select
        e.id,
        c.id,
        current_timestamp
    from (
        values
            ('animal-town-endings', '动物迷城'),
            ('animal-town-endings', '结局'),
            ('animal-town-skills', '动物迷城'),
            ('animal-town-skills', '技能'),
            ('animal-town-factions', '动物迷城'),
            ('animal-town-factions', '阵营')
    ) as mapping(entry_slug, category_name)
    join entry e on e.slug = mapping.entry_slug
    join wiki_category c on c.name = mapping.category_name
    on conflict (entry_id, category_id) do nothing;

    delete from entry_link
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-endings',
            'animal-town-skills',
            'animal-town-factions'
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
            ('animal-town-endings', '动物迷城/任务/主线'),
            ('animal-town-endings', '动物迷城/任务/支线'),
            ('animal-town-endings', '动物迷城/阵营关系'),
            ('animal-town-endings', '动物迷城/角色/关键 NPC'),
            ('animal-town-skills', '动物迷城/核心机制'),
            ('animal-town-skills', '动物迷城/角色/主角'),
            ('animal-town-skills', '动物迷城/地图/工坊'),
            ('animal-town-skills', '动物迷城/任务/主线'),
            ('animal-town-skills', '动物迷城/技能/基础技能'),
            ('animal-town-skills', '动物迷城/技能/特殊技能'),
            ('animal-town-skills', '动物迷城/技能/制作技能'),
            ('animal-town-factions', '动物迷城/角色/关键 NPC'),
            ('animal-town-factions', '动物迷城/任务/主线'),
            ('animal-town-factions', '动物迷城/结局路线'),
            ('animal-town-factions', '动物迷城/阵营/囚犯'),
            ('animal-town-factions', '动物迷城/阵营/狱警'),
            ('animal-town-factions', '动物迷城/阵营/商人')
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
        '首批真实内容补全（第四轮）',
        current_timestamp
    from entry e
    where e.slug in (
        'animal-town-endings',
        'animal-town-skills',
        'animal-town-factions'
    )
    and not exists (
        select 1
        from entry_audit_log log
        where log.entry_id = e.id
          and log.version_id = e.current_version_id
          and log.action = 'UPDATE'
          and log.remark = '首批真实内容补全（第四轮）'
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
    'animal-town-endings',
    'animal-town-skills',
    'animal-town-factions'
)
order by e.slug;
