# SQL Initialization

Recommended:

1. Execute [00-init-all.sql](d:/RFGZ/myWiki/backend/sql/00-init-all.sql)
2. Or run in order:
   `01-system.sql -> 02-wiki.sql -> 03-seed-data.sql -> 04-auth-token.sql`
3. If you want a default administrator account, then run:
   `05-admin-seed.sql`
4. If you want the default `动物迷城` game wiki skeleton, then run:
   `06-animal-town-seed.sql`
5. If you want the second-level `动物迷城` pages, then run:
   `07-animal-town-subpages-seed.sql`
6. If you want reusable `动物迷城` template pages, then run:
   `08-animal-town-template-seed.sql`
7. If you want `动物迷城` item / skill / faction skeleton pages, then run:
   `09-animal-town-systems-seed.sql`
8. If you want second-level `动物迷城` system subpages, then run:
   `10-animal-town-systems-subpages-seed.sql`

Database:

- `PostgreSQL`

Notes:

- These scripts target the default `public` schema
- They use `if not exists` and `on conflict do nothing`, so they are safe to rerun
- The default admin account created by `05-admin-seed.sql` is:
  `username=admin`
  `password=Admin@123456`
- Change the default admin password after the first login
- `06-animal-town-seed.sql` will create a starter module with topic pages like:
  `动物迷城/专题首页`, `动物迷城/新手入门`, `动物迷城/角色图鉴`, `动物迷城/地图总览`, `动物迷城/任务攻略`, `动物迷城/结局路线`
- `07-animal-town-subpages-seed.sql` will create subpages like:
  `动物迷城/角色/主角`, `动物迷城/角色/关键 NPC`, `动物迷城/地图/牢房区`, `动物迷城/地图/工坊`, `动物迷城/任务/主线`, `动物迷城/任务/支线`
- `08-animal-town-template-seed.sql` will create reusable template pages like:
  `动物迷城/模板/角色属性模板`, `动物迷城/模板/任务流程模板`, `动物迷城/模板/地图点位模板`, `动物迷城/模板/结局条件模板`
- `09-animal-town-systems-seed.sql` will create system pages like:
  `动物迷城/道具总览`, `动物迷城/技能总览`, `动物迷城/阵营关系`
- `10-animal-town-systems-subpages-seed.sql` will create second-level system pages like:
  `动物迷城/道具/工具`, `动物迷城/道具/违禁品`, `动物迷城/道具/资源`,
  `动物迷城/技能/基础技能`, `动物迷城/技能/特殊技能`, `动物迷城/技能/制作技能`,
  `动物迷城/阵营/囚犯`, `动物迷城/阵营/狱警`, `动物迷城/阵营/商人`
