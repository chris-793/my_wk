-- 说明：
-- 1. 这个脚本用于给“动物迷城”的第八批核心页补充半真实记录风格内容。
-- 2. 请先执行 13 / 14 / 17 / 18，对应回链会更完整。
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

    create temporary table tmp_animal_town_eighth_batch_content (
        entry_slug         varchar(200),
        summary            varchar(500),
        content_markdown   text,
        content_html       text
    ) on commit drop;

    insert into tmp_animal_town_eighth_batch_content (entry_slug, summary, content_markdown, content_html)
    values
    (
        'animal-town-character-key-npc',
        '动物迷城关键 NPC 页第二阶段补强版，按“主线引导、资源入口、风险节点”三类给出更像实际记录的条目结构。',
        $markdown$
# 动物迷城/角色/关键 NPC

这一版开始把“关键 NPC”从目录页往记录页推进。
目标不是一次性写全所有人物，而是先给出三类最值得优先落笔的对象，让后续真实录入时有固定模板可套。

## 建议优先记录的三类关键 NPC

### 1. 主线引导型 NPC

这类人物的特点是：

- 第一次明确推动 [[动物迷城/任务/主线]]
- 会在前几天频繁被玩家接触
- 对“下一步该去哪”有明显指向作用

建议记录字段：

- 首次接触地点与时段
- 首次接触后提供的信息类型
- 与主线哪个阶段强绑定
- 错过后是否会导致推进延后

### 2. 资源入口型 NPC

这类人物的价值通常体现在：

- 能提供稳定交易或交换
- 能影响 [[动物迷城/道具/资源]] 的获取效率
- 能和 [[动物迷城/地图/工坊]]、[[动物迷城/技能/制作技能]] 形成收益循环

建议记录字段：

- 资源或服务类型
- 触发前置条件
- 可重复利用程度
- 与支线收益的关系

### 3. 风险节点型 NPC

这类人物不一定最常见，但经常决定路线风险：

- 会改变阵营态度
- 会影响违禁品、巡逻或高压区域风险
- 会在中后期回流到 [[动物迷城/结局路线]]

建议记录字段：

- 触发风险的行为或条件
- 影响到的阵营或区域
- 是否会锁死部分路线
- 是否存在缓和或替代方案

## 当前推荐的记录顺序

1. 先补“主线引导型 NPC”
2. 再补“资源入口型 NPC”
3. 最后补“风险节点型 NPC”

## 页面结构建议

后续真的开始录人物时，推荐每个 NPC 都至少有这四段：

- 出没规律
- 可提供的信息或资源
- 关联任务
- 长期影响

## 继续阅读

- [[动物迷城/任务/主线]]
- [[动物迷城/任务/支线]]
- [[动物迷城/地图/工坊]]
- [[动物迷城/结局路线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/角色/关键 NPC

这一版开始把“关键 NPC”从目录页往记录页推进。
目标不是一次性写全所有人物，而是先给出三类最值得优先落笔的对象，让后续真实录入时有固定模板可套。

## 建议优先记录的三类关键 NPC

### 1. 主线引导型 NPC

这类人物的特点是：

- 第一次明确推动 <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- 会在前几天频繁被玩家接触
- 对“下一步该去哪”有明显指向作用

建议记录字段：

- 首次接触地点与时段
- 首次接触后提供的信息类型
- 与主线哪个阶段强绑定
- 错过后是否会导致推进延后

### 2. 资源入口型 NPC

这类人物的价值通常体现在：

- 能提供稳定交易或交换
- 能影响 <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a> 的获取效率
- 能和 <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>、<a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a> 形成收益循环

建议记录字段：

- 资源或服务类型
- 触发前置条件
- 可重复利用程度
- 与支线收益的关系

### 3. 风险节点型 NPC

这类人物不一定最常见，但经常决定路线风险：

- 会改变阵营态度
- 会影响违禁品、巡逻或高压区域风险
- 会在中后期回流到 <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>

建议记录字段：

- 触发风险的行为或条件
- 影响到的阵营或区域
- 是否会锁死部分路线
- 是否存在缓和或替代方案

## 当前推荐的记录顺序

1. 先补“主线引导型 NPC”
2. 再补“资源入口型 NPC”
3. 最后补“风险节点型 NPC”

## 页面结构建议

后续真的开始录人物时，推荐每个 NPC 都至少有这四段：

- 出没规律
- 可提供的信息或资源
- 关联任务
- 长期影响

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a></pre>
$html$
    ),
    (
        'animal-town-quest-mainline',
        '动物迷城主线任务页第二阶段补强版，把主线拆成开局、转折、锁线三段，更接近实际攻略记录结构。',
        $markdown$
# 动物迷城/任务/主线

这一版把主线页从“解释为什么重要”往“怎么记阶段信息”推进。
核心目标是让你后面录真实流程时，不会把所有步骤混成一团，而是能稳定按阶段归档。

## 建议先拆成三段记录

### 1. 开局熟悉段

这一段主要关注：

- 哪个地点最早让玩家理解日常节奏
- 哪个 NPC 最先明确推动主线
- 哪些行动会影响前几天的节奏稳定性

建议记录字段：

- 起始触发点
- 推荐时段
- 容易踩的坑
- 回报是什么

### 2. 路线转折段

这一段开始出现“选哪个方向更值”的问题：

- 是否优先经营关系
- 是否优先跑资源循环
- 是否优先打开新区域或新系统

建议记录字段：

- 关键选择节点
- 相关人物或阵营
- 会影响到的支线与地图
- 是否存在明显优先级

### 3. 结局锁线段

这一段开始需要把信息和 [[动物迷城/结局路线]] 联动看：

- 哪些节点一旦错过就很难补救
- 哪些关系或资源条件会成为门槛
- 哪些阵营倾向会改变最终走向

建议记录字段：

- 锁线条件
- 可逆/不可逆
- 影响到的结局大类
- 是否有补救路径

## 当前最适合补进来的具体信息

- 牢房区相关的前期高频触发
- 与关键 NPC 的首次强绑定节点
- 会影响工坊和资源循环开放节奏的主线节点

## 页面使用建议

后面真开始写真实流程时，推荐每段都尽量保留：

- 前置条件
- 推荐做法
- 风险提示
- 结果影响

## 继续阅读

- [[动物迷城/角色/关键 NPC]]
- [[动物迷城/地图/牢房区]]
- [[动物迷城/地图/工坊]]
- [[动物迷城/结局路线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/任务/主线

这一版把主线页从“解释为什么重要”往“怎么记阶段信息”推进。
核心目标是让你后面录真实流程时，不会把所有步骤混成一团，而是能稳定按阶段归档。

## 建议先拆成三段记录

### 1. 开局熟悉段

这一段主要关注：

- 哪个地点最早让玩家理解日常节奏
- 哪个 NPC 最先明确推动主线
- 哪些行动会影响前几天的节奏稳定性

建议记录字段：

- 起始触发点
- 推荐时段
- 容易踩的坑
- 回报是什么

### 2. 路线转折段

这一段开始出现“选哪个方向更值”的问题：

- 是否优先经营关系
- 是否优先跑资源循环
- 是否优先打开新区域或新系统

建议记录字段：

- 关键选择节点
- 相关人物或阵营
- 会影响到的支线与地图
- 是否存在明显优先级

### 3. 结局锁线段

这一段开始需要把信息和 <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a> 联动看：

- 哪些节点一旦错过就很难补救
- 哪些关系或资源条件会成为门槛
- 哪些阵营倾向会改变最终走向

建议记录字段：

- 锁线条件
- 可逆/不可逆
- 影响到的结局大类
- 是否有补救路径

## 当前最适合补进来的具体信息

- 牢房区相关的前期高频触发
- 与关键 NPC 的首次强绑定节点
- 会影响工坊和资源循环开放节奏的主线节点

## 页面使用建议

后面真开始写真实流程时，推荐每段都尽量保留：

- 前置条件
- 推荐做法
- 风险提示
- 结果影响

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a>
- <a class="wiki-link" href="/entries/animal-town-map-cell-block" data-router-link="true">动物迷城/地图/牢房区</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a></pre>
$html$
    ),
    (
        'animal-town-map-workshop',
        '动物迷城工坊页第二阶段补强版，增加“资源输入、加工节点、收益输出”三段式记录框架。',
        $markdown$
# 动物迷城/地图/工坊

这一版开始把工坊页从“功能地点说明”升级成“收益链记录页”。
重点不是单纯说这里能做什么，而是把它放进一条完整的资源转化路径里。

## 工坊页建议先按三段记录

### 1. 资源输入

这一段回答：

- 哪些资源最值得带到这里
- 这些资源通常从哪里来
- 哪些资源是前期常见、但未经加工价值一般的

关联页面：

- [[动物迷城/道具/资源]]
- [[动物迷城/任务/支线]]

### 2. 加工节点

这一段回答：

- 哪些加工最值得优先记录
- 需要什么技能、人物或前置条件
- 哪些操作会明显改变资源价值

关联页面：

- [[动物迷城/技能/制作技能]]
- [[动物迷城/角色/关键 NPC]]

### 3. 收益输出

这一段回答：

- 加工后的东西更适合卖、交任务还是自留
- 哪些产出会明显改善后续推进
- 哪些收益会和商人关系或阵营路线挂钩

关联页面：

- [[动物迷城/阵营/商人]]
- [[动物迷城/任务/主线]]

## 当前推荐优先补的实际记录

- 前期最容易形成循环的 1 到 2 条加工链
- 会受主线开放节奏影响的功能节点
- 和关键 NPC 或支线绑定的特殊加工入口

## 页面结构建议

后续录真实数据时，工坊页可以优先固定这四段：

- 输入材料
- 前置条件
- 加工结果
- 最佳用途

## 继续阅读

- [[动物迷城/道具/资源]]
- [[动物迷城/技能/制作技能]]
- [[动物迷城/阵营/商人]]
- [[动物迷城/任务/支线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/地图/工坊

这一版开始把工坊页从“功能地点说明”升级成“收益链记录页”。
重点不是单纯说这里能做什么，而是把它放进一条完整的资源转化路径里。

## 工坊页建议先按三段记录

### 1. 资源输入

这一段回答：

- 哪些资源最值得带到这里
- 这些资源通常从哪里来
- 哪些资源是前期常见、但未经加工价值一般的

关联页面：

- <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a>

### 2. 加工节点

这一段回答：

- 哪些加工最值得优先记录
- 需要什么技能、人物或前置条件
- 哪些操作会明显改变资源价值

关联页面：

- <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a>
- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a>

### 3. 收益输出

这一段回答：

- 加工后的东西更适合卖、交任务还是自留
- 哪些产出会明显改善后续推进
- 哪些收益会和商人关系或阵营路线挂钩

关联页面：

- <a class="wiki-link" href="/entries/animal-town-faction-merchants" data-router-link="true">动物迷城/阵营/商人</a>
- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>

## 当前推荐优先补的实际记录

- 前期最容易形成循环的 1 到 2 条加工链
- 会受主线开放节奏影响的功能节点
- 和关键 NPC 或支线绑定的特殊加工入口

## 页面结构建议

后续录真实数据时，工坊页可以优先固定这四段：

- 输入材料
- 前置条件
- 加工结果
- 最佳用途

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a>
- <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a>
- <a class="wiki-link" href="/entries/animal-town-faction-merchants" data-router-link="true">动物迷城/阵营/商人</a>
- <a class="wiki-link" href="/entries/animal-town-quest-sidequests" data-router-link="true">动物迷城/任务/支线</a></pre>
$html$
    );

    update entry_version version
    set summary = seed.summary,
        content_markdown = seed.content_markdown,
        content_html = seed.content_html
    from entry e
    join tmp_animal_town_eighth_batch_content seed
      on seed.entry_slug = e.slug
    where version.id = e.current_version_id;

    update entry e
    set updated_at = current_timestamp
    from tmp_animal_town_eighth_batch_content seed
    where e.slug = seed.entry_slug;

    delete from entry_category
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-character-key-npc',
            'animal-town-quest-mainline',
            'animal-town-map-workshop'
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
            ('animal-town-quest-mainline', '动物迷城'),
            ('animal-town-quest-mainline', '任务'),
            ('animal-town-map-workshop', '动物迷城'),
            ('animal-town-map-workshop', '地图')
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
            'animal-town-quest-mainline',
            'animal-town-map-workshop'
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
            ('animal-town-character-key-npc', '动物迷城/任务/主线'),
            ('animal-town-character-key-npc', '动物迷城/任务/支线'),
            ('animal-town-character-key-npc', '动物迷城/道具/资源'),
            ('animal-town-character-key-npc', '动物迷城/地图/工坊'),
            ('animal-town-character-key-npc', '动物迷城/技能/制作技能'),
            ('animal-town-character-key-npc', '动物迷城/结局路线'),
            ('animal-town-quest-mainline', '动物迷城/角色/关键 NPC'),
            ('animal-town-quest-mainline', '动物迷城/地图/牢房区'),
            ('animal-town-quest-mainline', '动物迷城/地图/工坊'),
            ('animal-town-quest-mainline', '动物迷城/结局路线'),
            ('animal-town-map-workshop', '动物迷城/道具/资源'),
            ('animal-town-map-workshop', '动物迷城/技能/制作技能'),
            ('animal-town-map-workshop', '动物迷城/阵营/商人'),
            ('animal-town-map-workshop', '动物迷城/任务/支线'),
            ('animal-town-map-workshop', '动物迷城/任务/主线'),
            ('animal-town-map-workshop', '动物迷城/角色/关键 NPC')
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
        '首批真实内容补全（第八轮）',
        current_timestamp
    from entry e
    where e.slug in (
        'animal-town-character-key-npc',
        'animal-town-quest-mainline',
        'animal-town-map-workshop'
    )
    and not exists (
        select 1
        from entry_audit_log log
        where log.entry_id = e.id
          and log.version_id = e.current_version_id
          and log.action = 'UPDATE'
          and log.remark = '首批真实内容补全（第八轮）'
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
    'animal-town-quest-mainline',
    'animal-town-map-workshop'
)
order by e.slug;
