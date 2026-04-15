-- 说明：
-- 1. 这个脚本用于给“动物迷城”模板词条补充默认分类关系。
-- 2. 请先执行 02-wiki.sql 和 08-animal-town-template-seed.sql。
-- 3. 已存在的分类关系会自动跳过，可重复执行。

do $$
begin
    insert into wiki_category (name, slug, created_at, updated_at)
    values
        ('动物迷城', 'animal-town', current_timestamp, current_timestamp),
        ('角色', 'character', current_timestamp, current_timestamp),
        ('任务', 'quest', current_timestamp, current_timestamp),
        ('地图', 'map', current_timestamp, current_timestamp),
        ('结局', 'ending', current_timestamp, current_timestamp)
    on conflict (name) do update
        set updated_at = excluded.updated_at;

    insert into entry_category (entry_id, category_id, created_at)
    select
        e.id,
        c.id,
        current_timestamp
    from (
        values
            ('animal-town-template-character-sheet', '动物迷城'),
            ('animal-town-template-character-sheet', '角色'),
            ('animal-town-template-quest-flow', '动物迷城'),
            ('animal-town-template-quest-flow', '任务'),
            ('animal-town-template-map-node', '动物迷城'),
            ('animal-town-template-map-node', '地图'),
            ('animal-town-template-ending-requirements', '动物迷城'),
            ('animal-town-template-ending-requirements', '结局')
    ) as mapping(entry_slug, category_name)
    join entry e on e.slug = mapping.entry_slug
    join wiki_category c on c.name = mapping.category_name
    on conflict (entry_id, category_id) do nothing;
end $$;
