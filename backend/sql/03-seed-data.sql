insert into sys_role (code, name, description)
values
    ('GUEST', 'Guest', 'Read-only access'),
    ('EDITOR', 'Editor', 'Can create and edit entries'),
    ('ADMIN', 'Admin', 'Can review, rollback and ban users')
on conflict (code) do nothing;

insert into sys_permission (code, name, description)
values
    ('entry:read', 'Read Entry', 'View entry detail and history'),
    ('entry:create', 'Create Entry', 'Create a new entry'),
    ('entry:update', 'Update Entry', 'Edit an existing entry'),
    ('entry:rollback', 'Rollback Entry', 'Rollback to a historical version'),
    ('entry:review', 'Review Entry', 'Review and publish content'),
    ('entry:delete', 'Delete Entry', 'Delete or archive an entry'),
    ('user:ban', 'Ban User', 'Allow admin to ban a user')
on conflict (code) do nothing;

insert into sys_role_permission (role_id, permission_id)
select r.id, p.id
from sys_role r
join sys_permission p on p.code in ('entry:read')
where r.code = 'GUEST'
on conflict (role_id, permission_id) do nothing;

insert into sys_role_permission (role_id, permission_id)
select r.id, p.id
from sys_role r
join sys_permission p on p.code in ('entry:read', 'entry:create', 'entry:update')
where r.code = 'EDITOR'
on conflict (role_id, permission_id) do nothing;

insert into sys_role_permission (role_id, permission_id)
select r.id, p.id
from sys_role r
join sys_permission p on p.code in (
    'entry:read',
    'entry:create',
    'entry:update',
    'entry:rollback',
    'entry:review',
    'entry:delete',
    'user:ban'
)
where r.code = 'ADMIN'
on conflict (role_id, permission_id) do nothing;
