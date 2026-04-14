# myWiki Frontend

## Stack

- `Vue 3`
- `Vite`
- `Pinia`
- `Vue Router`

## Start

From `[frontend](d:/RFGZ/myWiki/frontend)`:

```bash
npm install
npm run dev
```

## API Configuration

During development, Vite proxies `/api` requests to `http://localhost:8081` by default.

Copy `.env.example` to `.env` only if you want to override the backend address.

Default:

```env
VITE_API_BASE_URL=http://localhost:8081
```

## Available Views

- `/` home dashboard
- `/login` sign-in screen
- `/entries/new` create entry
- `/entries/:slug` entry detail and version trail
- `/entries/:id/edit` edit entry
- `/entries/:id/compare?from=1&to=2` compare versions
