# myWiki Backend

## Prerequisites

- `PostgreSQL`
- `JDK 17+`
- `Maven 3.9+`

This project has been compiled locally with `JDK 18`.

## Database Setup

1. Create a database, for example:

```sql
create database mywiki;
```

2. Execute the initialization script:

`[00-init-all.sql](d:/RFGZ/myWiki/backend/sql/00-init-all.sql)`

3. If you want a default admin user, execute:

`[05-admin-seed.sql](d:/RFGZ/myWiki/backend/sql/05-admin-seed.sql)`

Default admin credentials:

- username: `admin`
- password: `Admin@123456`

## Application Configuration

Update `[application.yml](d:/RFGZ/myWiki/backend/src/main/resources/application.yml)` before startup:

- `spring.datasource.url`
- `spring.datasource.username`
- `spring.datasource.password`
- `jwt.secret`

Use a strong JWT secret in production.

## Start the Service

From `[backend](d:/RFGZ/myWiki/backend)`:

```bash
mvn spring-boot:run
```

## Main APIs

Authentication:

- `POST /api/auth/register`
- `POST /api/auth/login`
- `POST /api/auth/refresh`
- `POST /api/auth/logout`
- `GET /api/auth/me`

Entries:

- `POST /api/entries`
- `PUT /api/entries/{entryId}`
- `GET /api/entries/{entryId}`
- `GET /api/entries/slug/{slug}`
- `GET /api/entries/{entryId}/versions`
- `GET /api/entries/{entryId}/versions/{versionNo}`

## Quick Test

Login:

```http
POST /api/auth/login
Content-Type: application/json

{
  "username": "admin",
  "password": "Admin@123456"
}
```

Create an entry:

```http
POST /api/entries
Authorization: Bearer <accessToken>
Content-Type: application/json

{
  "title": "Java Basics",
  "slug": "java-basics",
  "contentMarkdown": "# Java Basics\nThis is the first entry.",
  "summary": "initial version",
  "status": "PUBLISHED"
}
```

Refresh token:

```http
POST /api/auth/refresh
Content-Type: application/json

{
  "refreshToken": "<refreshToken>"
}
```

Logout:

```http
POST /api/auth/logout
Authorization: Bearer <accessToken>
Content-Type: application/json

{
  "refreshToken": "<refreshToken>"
}
```
