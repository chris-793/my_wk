-- 说明：
-- 1. 这个脚本用于给“动物迷城”的第九批核心页补充更接近真实笔记的记录块内容。
-- 2. 请先执行 18 / 19；这样资源、主线、NPC 的回链会更完整。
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

    create temporary table tmp_animal_town_ninth_batch_content (
        entry_slug         varchar(200),
        summary            varchar(500),
        content_markdown   text,
        content_html       text
    ) on commit drop;

    insert into tmp_animal_town_ninth_batch_content (entry_slug, summary, content_markdown, content_html)
    values
    (
        'animal-town-character-key-npc',
        '动物迷城关键 NPC 页第三阶段补强版，加入 3 组更接近真实游玩笔记的记录块模板。',
        $markdown$
# 动物迷城/角色/关键 NPC

这一版开始加入“像实际游玩笔记”的记录块。
为了避免误写正式设定，下面统一用“待补正式姓名/称呼”的方式保留槽位，但每条记录都已经具备可直接套用的观察结构。

## 记录块 A：开局引导型 NPC（待补正式姓名）

### 观察结论

- 首次接触通常发生在前两天的高频活动区。
- 这类 NPC 的价值不在奖励，而在于明确告诉玩家“下一步该去哪”。
- 如果第一次对话时没有把地点、时段和后续目标记下来，主线会明显变得松散。

### 前置条件

- 已进入可稳定往返的基础区域
- 尚未触发明显的路线分歧
- 玩家还处于整理日常节奏阶段

### 常见提供内容

- 下一个主线地点提示
- 第一个高价值人物线索
- 对某个区域时段价值的提醒

### 影响结果

- 直接影响 [[动物迷城/任务/主线]] 的开局熟悉段
- 间接提升 [[动物迷城/新手入门]] 的可执行性
- 会成为后续“第一次主线强绑定节点”的记录起点

## 记录块 B：资源入口型 NPC（待补正式姓名）

### 观察结论

- 这类 NPC 的真正价值常常不是一次性给资源，而是打开“反复可用”的交换入口。
- 如果能和 [[动物迷城/地图/工坊]]、[[动物迷城/技能/制作技能]] 连起来，收益会显著提高。
- 最容易漏记的是他们的刷新时段和交换门槛。

### 前置条件

- 玩家已经开始接触资源循环
- 至少有一种可重复获取的基础素材
- 对工坊或交易系统已有初步认识

### 常见提供内容

- 资源交换
- 加工前置提示
- 支线相关材料线索

### 影响结果

- 影响 [[动物迷城/道具/资源]] 的处理方式
- 影响工坊页里“输入材料 -> 加工结果”的记录链
- 会改变支线任务的长期收益判断

## 记录块 C：风险节点型 NPC（待补正式姓名）

### 观察结论

- 这类 NPC 不一定出场最早，但往往会放大违禁、巡逻或阵营压力。
- 与他们相关的记录如果只写“发生了什么”，后面很难复盘原因。
- 最好在首次出问题时就把地点、时段、触发行为和后果记清楚。

### 前置条件

- 已接触到较高风险区域或违禁品
- 开始出现阵营态度变化
- 某些选择已经不再是纯收益判断

### 常见风险类型

- 触发巡逻压力
- 限制路线或行动时段
- 放大某类持有物或行为的惩罚

### 影响结果

- 会反向影响 [[动物迷城/结局路线]]
- 会提高 [[动物迷城/道具/违禁品]] 的记录优先级
- 会让某些支线从“高收益”变成“高风险”

## 推荐录入格式

后面真的开始填真人物时，推荐每个 NPC 至少保留：

- 首次接触
- 稳定价值
- 风险点
- 长期影响

## 继续阅读

- [[动物迷城/任务/主线]]
- [[动物迷城/道具/资源]]
- [[动物迷城/地图/工坊]]
- [[动物迷城/结局路线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/角色/关键 NPC

这一版开始加入“像实际游玩笔记”的记录块。
为了避免误写正式设定，下面统一用“待补正式姓名/称呼”的方式保留槽位，但每条记录都已经具备可直接套用的观察结构。

## 记录块 A：开局引导型 NPC（待补正式姓名）

### 观察结论

- 首次接触通常发生在前两天的高频活动区。
- 这类 NPC 的价值不在奖励，而在于明确告诉玩家“下一步该去哪”。
- 如果第一次对话时没有把地点、时段和后续目标记下来，主线会明显变得松散。

### 前置条件

- 已进入可稳定往返的基础区域
- 尚未触发明显的路线分歧
- 玩家还处于整理日常节奏阶段

### 常见提供内容

- 下一个主线地点提示
- 第一个高价值人物线索
- 对某个区域时段价值的提醒

### 影响结果

- 直接影响 <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a> 的开局熟悉段
- 间接提升 <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a> 的可执行性
- 会成为后续“第一次主线强绑定节点”的记录起点

## 记录块 B：资源入口型 NPC（待补正式姓名）

### 观察结论

- 这类 NPC 的真正价值常常不是一次性给资源，而是打开“反复可用”的交换入口。
- 如果能和 <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>、<a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a> 连起来，收益会显著提高。
- 最容易漏记的是他们的刷新时段和交换门槛。

### 前置条件

- 玩家已经开始接触资源循环
- 至少有一种可重复获取的基础素材
- 对工坊或交易系统已有初步认识

### 常见提供内容

- 资源交换
- 加工前置提示
- 支线相关材料线索

### 影响结果

- 影响 <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a> 的处理方式
- 影响工坊页里“输入材料 -&gt; 加工结果”的记录链
- 会改变支线任务的长期收益判断

## 记录块 C：风险节点型 NPC（待补正式姓名）

### 观察结论

- 这类 NPC 不一定出场最早，但往往会放大违禁、巡逻或阵营压力。
- 与他们相关的记录如果只写“发生了什么”，后面很难复盘原因。
- 最好在首次出问题时就把地点、时段、触发行为和后果记清楚。

### 前置条件

- 已接触到较高风险区域或违禁品
- 开始出现阵营态度变化
- 某些选择已经不再是纯收益判断

### 常见风险类型

- 触发巡逻压力
- 限制路线或行动时段
- 放大某类持有物或行为的惩罚

### 影响结果

- 会反向影响 <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>
- 会提高 <a class="wiki-link" href="/entries/animal-town-item-contraband" data-router-link="true">动物迷城/道具/违禁品</a> 的记录优先级
- 会让某些支线从“高收益”变成“高风险”

## 推荐录入格式

后面真的开始填真人物时，推荐每个 NPC 至少保留：

- 首次接触
- 稳定价值
- 风险点
- 长期影响

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-quest-mainline" data-router-link="true">动物迷城/任务/主线</a>
- <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a></pre>
$html$
    ),
    (
        'animal-town-item-resources',
        '动物迷城资源页第二阶段补强版，加入 3 组更接近真实笔记的资源处理记录块。',
        $markdown$
# 动物迷城/道具/资源

这一版开始把资源页从“分类说明”推进到“处理决策笔记”。
目标不是罗列素材名，而是先把最常见的三种处理情境写出来，后面好直接往里填真实条目。

## 记录块 A：前期常见素材

### 观察结论

- 这类资源获取稳定，但单次价值通常不高。
- 真正的区别不在“拿不拿”，而在“是立刻处理还是先囤积”。
- 如果工坊和商人路线都没开，过早卖掉可能会降低中期收益。

### 前置条件

- 玩家处于开局或开局后不久
- 素材来源主要来自安全区或低风险区
- 尚未形成完整制作链

### 处理建议

- 先记获取来源是否稳定
- 再记它能不能被 [[动物迷城/技能/制作技能]] 放大价值
- 最后判断是否值得直接出售

### 影响结果

- 影响前期资源周转速度
- 影响工坊开放后的第一批收益
- 影响支线提交时的容错空间

## 记录块 B：中期加工素材

### 观察结论

- 这类资源单看普通，但一旦进入工坊或特殊加工链，价值会明显变化。
- 最容易漏记的是“需要什么前置条件才能真正值钱”。
- 如果没有把人物、地点、技能三者一起记，后面很难复用。

### 前置条件

- 已解锁部分工坊功能
- 已有基础或制作技能支撑
- 已开始接触高于日常循环的收益路线

### 处理建议

- 记录最短加工路径
- 记录是否依赖特定 NPC 或特定时段
- 记录产出是更适合卖、交任务还是留作后续

### 影响结果

- 影响 [[动物迷城/地图/工坊]] 的价值判断
- 影响支线的真实收益率
- 影响商人路线和自产路线的优先级

## 记录块 C：高风险高价值素材

### 观察结论

- 这类资源常常伴随违禁、阵营压力或路线风险。
- “值不值钱”不是唯一问题，“值不值得现在拿”更重要。
- 如果不和风险页、阵营页联动记录，后面很容易误判。

### 前置条件

- 已接触中后期区域或高压行动
- 已出现阵营态度变化
- 某些物品持有或流转开始伴随惩罚

### 处理建议

- 记录风险来源
- 记录是否存在安全处理窗口
- 记录是否能通过商人、支线或特殊技能转化风险

### 影响结果

- 影响 [[动物迷城/道具/违禁品]] 的优先级
- 影响路线推进节奏
- 影响最终资源策略是“稳健型”还是“高风险高收益型”

## 继续阅读

- [[动物迷城/道具总览]]
- [[动物迷城/技能/制作技能]]
- [[动物迷城/阵营/商人]]
- [[动物迷城/道具/违禁品]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/道具/资源

这一版开始把资源页从“分类说明”推进到“处理决策笔记”。
目标不是罗列素材名，而是先把最常见的三种处理情境写出来，后面好直接往里填真实条目。

## 记录块 A：前期常见素材

### 观察结论

- 这类资源获取稳定，但单次价值通常不高。
- 真正的区别不在“拿不拿”，而在“是立刻处理还是先囤积”。
- 如果工坊和商人路线都没开，过早卖掉可能会降低中期收益。

### 前置条件

- 玩家处于开局或开局后不久
- 素材来源主要来自安全区或低风险区
- 尚未形成完整制作链

### 处理建议

- 先记获取来源是否稳定
- 再记它能不能被 <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a> 放大价值
- 最后判断是否值得直接出售

### 影响结果

- 影响前期资源周转速度
- 影响工坊开放后的第一批收益
- 影响支线提交时的容错空间

## 记录块 B：中期加工素材

### 观察结论

- 这类资源单看普通，但一旦进入工坊或特殊加工链，价值会明显变化。
- 最容易漏记的是“需要什么前置条件才能真正值钱”。
- 如果没有把人物、地点、技能三者一起记，后面很难复用。

### 前置条件

- 已解锁部分工坊功能
- 已有基础或制作技能支撑
- 已开始接触高于日常循环的收益路线

### 处理建议

- 记录最短加工路径
- 记录是否依赖特定 NPC 或特定时段
- 记录产出是更适合卖、交任务还是留作后续

### 影响结果

- 影响 <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a> 的价值判断
- 影响支线的真实收益率
- 影响商人路线和自产路线的优先级

## 记录块 C：高风险高价值素材

### 观察结论

- 这类资源常常伴随违禁、阵营压力或路线风险。
- “值不值钱”不是唯一问题，“值不值得现在拿”更重要。
- 如果不和风险页、阵营页联动记录，后面很容易误判。

### 前置条件

- 已接触中后期区域或高压行动
- 已出现阵营态度变化
- 某些物品持有或流转开始伴随惩罚

### 处理建议

- 记录风险来源
- 记录是否存在安全处理窗口
- 记录是否能通过商人、支线或特殊技能转化风险

### 影响结果

- 影响 <a class="wiki-link" href="/entries/animal-town-item-contraband" data-router-link="true">动物迷城/道具/违禁品</a> 的优先级
- 影响路线推进节奏
- 影响最终资源策略是“稳健型”还是“高风险高收益型”

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-items" data-router-link="true">动物迷城/道具总览</a>
- <a class="wiki-link" href="/entries/animal-town-skill-crafting" data-router-link="true">动物迷城/技能/制作技能</a>
- <a class="wiki-link" href="/entries/animal-town-faction-merchants" data-router-link="true">动物迷城/阵营/商人</a>
- <a class="wiki-link" href="/entries/animal-town-item-contraband" data-router-link="true">动物迷城/道具/违禁品</a></pre>
$html$
    ),
    (
        'animal-town-quest-mainline',
        '动物迷城主线任务页第三阶段补强版，加入 3 组更接近真实笔记的阶段记录块。',
        $markdown$
# 动物迷城/任务/主线

这一版开始给主线页加入“像真实攻略笔记”的阶段记录块。
核心目标是把最容易混乱的地方拆开，让你以后填具体内容时直接往对应块里加就行。

## 记录块 A：开局节奏确认段

### 观察结论

- 这一段真正重要的不是推进了多少，而是是否建立了稳定节奏。
- 如果前几次行动没有顺手记下地点、时段和人物，后面主线会显得非常碎。
- 最常见的问题不是战力不够，而是信息回收太差。

### 前置条件

- 玩家处于前两天或最早几个时段
- 仍在摸索安全区与常驻人物
- 尚未进入真正的路线分歧

### 建议记录

- 第一次明确主线的来源
- 第一个最值得重复去的地点
- 第一个不该错过的时段提示

### 影响结果

- 决定 [[动物迷城/新手入门]] 是否真正可执行
- 决定后续关键 NPC 记录是否成体系
- 决定主线能否顺畅过渡到中期

## 记录块 B：中段转折选择段

### 观察结论

- 这一段开始出现“资源、关系、区域开放”三者之间的竞争。
- 如果只记流程，不记“为什么现在做”，后面很难判断路线优先级。
- 最适合在这里开始同步记录工坊、支线和阵营变化。

### 前置条件

- 玩家已有基础主线推进
- 已接触关键 NPC 或工坊功能
- 已出现两个以上可选方向

### 建议记录

- 哪个选择更偏稳健
- 哪个选择更偏收益
- 哪个选择更容易触发后续风险

### 影响结果

- 直接影响工坊和资源循环何时成型
- 影响哪些支线会变成高优先级
- 影响阵营关系变化的速度

## 记录块 C：锁线前观察段

### 观察结论

- 这一段最大的价值不是“最后怎么选”，而是提前意识到哪些东西已经不能随便拖。
- 关系、资源和阵营倾向会在这一段开始真正汇总。
- 很多后期的懊悔，本质上都是这段没记清楚。

### 前置条件

- 已进入中后期推进
- 已出现明显的路线差异
- 部分结局条件已开始成形

### 建议记录

- 哪些节点错过很难补
- 哪些资源或人物关系是硬门槛
- 哪些阵营变化会显著缩小路线空间

### 影响结果

- 直接影响 [[动物迷城/结局路线]]
- 影响哪些支线还值得补做
- 影响资源是继续投入成长还是转为保底收尾

## 继续阅读

- [[动物迷城/角色/关键 NPC]]
- [[动物迷城/道具/资源]]
- [[动物迷城/地图/工坊]]
- [[动物迷城/结局路线]]
$markdown$,
        $html$
<pre class="wiki-rendered"># 动物迷城/任务/主线

这一版开始给主线页加入“像真实攻略笔记”的阶段记录块。
核心目标是把最容易混乱的地方拆开，让你以后填具体内容时直接往对应块里加就行。

## 记录块 A：开局节奏确认段

### 观察结论

- 这一段真正重要的不是推进了多少，而是是否建立了稳定节奏。
- 如果前几次行动没有顺手记下地点、时段和人物，后面主线会显得非常碎。
- 最常见的问题不是战力不够，而是信息回收太差。

### 前置条件

- 玩家处于前两天或最早几个时段
- 仍在摸索安全区与常驻人物
- 尚未进入真正的路线分歧

### 建议记录

- 第一次明确主线的来源
- 第一个最值得重复去的地点
- 第一个不该错过的时段提示

### 影响结果

- 决定 <a class="wiki-link" href="/entries/animal-town-beginner-guide" data-router-link="true">动物迷城/新手入门</a> 是否真正可执行
- 决定后续关键 NPC 记录是否成体系
- 决定主线能否顺畅过渡到中期

## 记录块 B：中段转折选择段

### 观察结论

- 这一段开始出现“资源、关系、区域开放”三者之间的竞争。
- 如果只记流程，不记“为什么现在做”，后面很难判断路线优先级。
- 最适合在这里开始同步记录工坊、支线和阵营变化。

### 前置条件

- 玩家已有基础主线推进
- 已接触关键 NPC 或工坊功能
- 已出现两个以上可选方向

### 建议记录

- 哪个选择更偏稳健
- 哪个选择更偏收益
- 哪个选择更容易触发后续风险

### 影响结果

- 直接影响工坊和资源循环何时成型
- 影响哪些支线会变成高优先级
- 影响阵营关系变化的速度

## 记录块 C：锁线前观察段

### 观察结论

- 这一段最大的价值不是“最后怎么选”，而是提前意识到哪些东西已经不能随便拖。
- 关系、资源和阵营倾向会在这一段开始真正汇总。
- 很多后期的懊悔，本质上都是这段没记清楚。

### 前置条件

- 已进入中后期推进
- 已出现明显的路线差异
- 部分结局条件已开始成形

### 建议记录

- 哪些节点错过很难补
- 哪些资源或人物关系是硬门槛
- 哪些阵营变化会显著缩小路线空间

### 影响结果

- 直接影响 <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a>
- 影响哪些支线还值得补做
- 影响资源是继续投入成长还是转为保底收尾

## 继续阅读

- <a class="wiki-link" href="/entries/animal-town-character-key-npc" data-router-link="true">动物迷城/角色/关键 NPC</a>
- <a class="wiki-link" href="/entries/animal-town-item-resources" data-router-link="true">动物迷城/道具/资源</a>
- <a class="wiki-link" href="/entries/animal-town-map-workshop" data-router-link="true">动物迷城/地图/工坊</a>
- <a class="wiki-link" href="/entries/animal-town-endings" data-router-link="true">动物迷城/结局路线</a></pre>
$html$
    );

    update entry_version version
    set summary = seed.summary,
        content_markdown = seed.content_markdown,
        content_html = seed.content_html
    from entry e
    join tmp_animal_town_ninth_batch_content seed
      on seed.entry_slug = e.slug
    where version.id = e.current_version_id;

    update entry e
    set updated_at = current_timestamp
    from tmp_animal_town_ninth_batch_content seed
    where e.slug = seed.entry_slug;

    delete from entry_category
    where entry_id in (
        select id
        from entry
        where slug in (
            'animal-town-character-key-npc',
            'animal-town-item-resources',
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
            ('animal-town-character-key-npc', '动物迷城'),
            ('animal-town-character-key-npc', '角色'),
            ('animal-town-item-resources', '动物迷城'),
            ('animal-town-item-resources', '道具'),
            ('animal-town-item-resources', '资源'),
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
            'animal-town-character-key-npc',
            'animal-town-item-resources',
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
            ('animal-town-character-key-npc', '动物迷城/任务/主线'),
            ('animal-town-character-key-npc', '动物迷城/新手入门'),
            ('animal-town-character-key-npc', '动物迷城/道具/资源'),
            ('animal-town-character-key-npc', '动物迷城/地图/工坊'),
            ('animal-town-character-key-npc', '动物迷城/技能/制作技能'),
            ('animal-town-character-key-npc', '动物迷城/道具/违禁品'),
            ('animal-town-character-key-npc', '动物迷城/结局路线'),
            ('animal-town-item-resources', '动物迷城/技能/制作技能'),
            ('animal-town-item-resources', '动物迷城/地图/工坊'),
            ('animal-town-item-resources', '动物迷城/阵营/商人'),
            ('animal-town-item-resources', '动物迷城/道具/违禁品'),
            ('animal-town-quest-mainline', '动物迷城/新手入门'),
            ('animal-town-quest-mainline', '动物迷城/角色/关键 NPC'),
            ('animal-town-quest-mainline', '动物迷城/地图/工坊'),
            ('animal-town-quest-mainline', '动物迷城/任务/支线'),
            ('animal-town-quest-mainline', '动物迷城/结局路线')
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
        '首批真实内容补全（第九轮）',
        current_timestamp
    from entry e
    where e.slug in (
        'animal-town-character-key-npc',
        'animal-town-item-resources',
        'animal-town-quest-mainline'
    )
    and not exists (
        select 1
        from entry_audit_log log
        where log.entry_id = e.id
          and log.version_id = e.current_version_id
          and log.action = 'UPDATE'
          and log.remark = '首批真实内容补全（第九轮）'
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
    'animal-town-item-resources',
    'animal-town-quest-mainline'
)
order by e.slug;
