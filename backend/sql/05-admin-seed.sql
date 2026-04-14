insert into app_user (
    username,
    password_hash,
    nickname,
    email,
    status,
    created_at,
    updated_at
)
values (
    'admin',
    '$2a$10$zoqH5RFuF0SLhi293HJ9j.vIXJfv0XXgW//FdnrPV/Nbw7oO9qRkO',
    'System Admin',
    'admin@mywiki.local',
    'ACTIVE',
    current_timestamp,
    current_timestamp
)
on conflict (username) do nothing;

insert into app_user_role (user_id, role_id, created_at)
select u.id, r.id, current_timestamp
from app_user u
join sys_role r on r.code = 'ADMIN'
where u.username = 'admin'
on conflict (user_id, role_id) do nothing;
