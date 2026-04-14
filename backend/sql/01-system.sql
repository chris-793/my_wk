create table if not exists app_user (
    id              bigserial primary key,
    username        varchar(50) not null unique,
    password_hash   varchar(255) not null,
    nickname        varchar(100) not null,
    email           varchar(100) unique,
    status          varchar(20) not null default 'ACTIVE',
    created_at      timestamp not null default current_timestamp,
    updated_at      timestamp not null default current_timestamp,
    constraint chk_app_user_status
        check (status in ('ACTIVE', 'BANNED', 'PENDING'))
);

create table if not exists sys_role (
    id              bigserial primary key,
    code            varchar(50) not null unique,
    name            varchar(100) not null,
    description     varchar(255),
    created_at      timestamp not null default current_timestamp
);

create table if not exists sys_permission (
    id              bigserial primary key,
    code            varchar(100) not null unique,
    name            varchar(100) not null,
    description     varchar(255),
    created_at      timestamp not null default current_timestamp
);

create table if not exists app_user_role (
    id              bigserial primary key,
    user_id         bigint not null,
    role_id         bigint not null,
    created_at      timestamp not null default current_timestamp,
    constraint fk_user_role_user
        foreign key (user_id) references app_user(id) on delete cascade,
    constraint fk_user_role_role
        foreign key (role_id) references sys_role(id) on delete cascade,
    constraint uk_user_role unique (user_id, role_id)
);

create table if not exists sys_role_permission (
    id              bigserial primary key,
    role_id         bigint not null,
    permission_id   bigint not null,
    created_at      timestamp not null default current_timestamp,
    constraint fk_role_permission_role
        foreign key (role_id) references sys_role(id) on delete cascade,
    constraint fk_role_permission_permission
        foreign key (permission_id) references sys_permission(id) on delete cascade,
    constraint uk_role_permission unique (role_id, permission_id)
);

create index if not exists idx_app_user_status
    on app_user(status);

create index if not exists idx_app_user_role_user_id
    on app_user_role(user_id);

create index if not exists idx_app_user_role_role_id
    on app_user_role(role_id);

create index if not exists idx_sys_role_permission_role_id
    on sys_role_permission(role_id);

create index if not exists idx_sys_role_permission_permission_id
    on sys_role_permission(permission_id);
