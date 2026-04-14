create table if not exists auth_refresh_token (
    id          bigserial primary key,
    user_id     bigint not null,
    token_id    varchar(64) not null unique,
    expires_at  timestamp not null,
    revoked_at  timestamp,
    created_at  timestamp not null default current_timestamp,
    updated_at  timestamp not null default current_timestamp,
    constraint fk_auth_refresh_token_user
        foreign key (user_id) references app_user(id) on delete cascade
);

create index if not exists idx_auth_refresh_token_user_id
    on auth_refresh_token(user_id);

create index if not exists idx_auth_refresh_token_expires_at
    on auth_refresh_token(expires_at);

create table if not exists auth_token_blacklist (
    id          bigserial primary key,
    token_id    varchar(64) not null unique,
    expires_at  timestamp not null,
    reason      varchar(50),
    created_at  timestamp not null default current_timestamp
);

create index if not exists idx_auth_token_blacklist_expires_at
    on auth_token_blacklist(expires_at);
