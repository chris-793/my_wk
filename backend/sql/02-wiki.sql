create table if not exists entry (
    id                  bigserial primary key,
    title               varchar(200) not null,
    slug                varchar(200) not null unique,
    status              varchar(20) not null default 'DRAFT',
    creator_id          bigint not null,
    current_version_id  bigint,
    created_at          timestamp not null default current_timestamp,
    updated_at          timestamp not null default current_timestamp,
    deleted_at          timestamp,
    constraint chk_entry_status
        check (status in ('DRAFT', 'PUBLISHED', 'PENDING_REVIEW', 'ARCHIVED')),
    constraint fk_entry_creator
        foreign key (creator_id) references app_user(id)
);

create table if not exists entry_version (
    id                  bigserial primary key,
    entry_id            bigint not null,
    version_no          integer not null,
    title_snapshot      varchar(200) not null,
    content_markdown    text not null,
    content_html        text,
    summary             varchar(500),
    diff_json           jsonb,
    editor_id           bigint not null,
    is_rollback         boolean not null default false,
    source_version_id   bigint,
    created_at          timestamp not null default current_timestamp,
    constraint fk_entry_version_entry
        foreign key (entry_id) references entry(id) on delete cascade,
    constraint fk_entry_version_editor
        foreign key (editor_id) references app_user(id),
    constraint fk_entry_version_source
        foreign key (source_version_id) references entry_version(id),
    constraint uk_entry_version unique (entry_id, version_no)
);

alter table entry
    drop constraint if exists fk_entry_current_version;

alter table entry
    add constraint fk_entry_current_version
    foreign key (current_version_id) references entry_version(id);

create table if not exists entry_link (
    id                  bigserial primary key,
    entry_id            bigint not null,
    linked_entry_title  varchar(200) not null,
    linked_entry_id     bigint,
    created_at          timestamp not null default current_timestamp,
    constraint fk_entry_link_entry
        foreign key (entry_id) references entry(id) on delete cascade,
    constraint fk_entry_link_linked_entry
        foreign key (linked_entry_id) references entry(id) on delete set null
);

create table if not exists entry_audit_log (
    id              bigserial primary key,
    entry_id        bigint not null,
    version_id      bigint,
    action          varchar(30) not null,
    operator_id     bigint not null,
    remark          varchar(500),
    created_at      timestamp not null default current_timestamp,
    constraint chk_entry_audit_action
        check (action in ('CREATE', 'UPDATE', 'REVIEW', 'ROLLBACK', 'DELETE')),
    constraint fk_audit_entry
        foreign key (entry_id) references entry(id) on delete cascade,
    constraint fk_audit_version
        foreign key (version_id) references entry_version(id) on delete set null,
    constraint fk_audit_operator
        foreign key (operator_id) references app_user(id)
);

create table if not exists wiki_category (
    id          bigserial primary key,
    name        varchar(50) not null unique,
    slug        varchar(100) not null unique,
    created_at  timestamp not null default current_timestamp,
    updated_at  timestamp not null default current_timestamp
);

create table if not exists entry_category (
    id          bigserial primary key,
    entry_id     bigint not null,
    category_id  bigint not null,
    created_at   timestamp not null default current_timestamp,
    constraint fk_entry_category_entry
        foreign key (entry_id) references entry(id) on delete cascade,
    constraint fk_entry_category_category
        foreign key (category_id) references wiki_category(id) on delete cascade,
    constraint uk_entry_category unique (entry_id, category_id)
);

create index if not exists idx_entry_title
    on entry(title);

create index if not exists idx_entry_status
    on entry(status);

create index if not exists idx_entry_creator_id
    on entry(creator_id);

create index if not exists idx_entry_version_entry_id
    on entry_version(entry_id);

create index if not exists idx_entry_version_editor_id
    on entry_version(editor_id);

create index if not exists idx_entry_version_created_at
    on entry_version(created_at desc);

create index if not exists idx_entry_link_entry_id
    on entry_link(entry_id);

create index if not exists idx_entry_link_linked_entry_id
    on entry_link(linked_entry_id);

create index if not exists idx_entry_audit_log_entry_id
    on entry_audit_log(entry_id);

create index if not exists idx_entry_audit_log_operator_id
    on entry_audit_log(operator_id);

create index if not exists idx_entry_audit_log_created_at
    on entry_audit_log(created_at desc);

create index if not exists idx_entry_category_entry_id
    on entry_category(entry_id);

create index if not exists idx_entry_category_category_id
    on entry_category(category_id);
