# Photogram

Photogram is a photography-sharing app with a React/Vite client, an Express API,
and a PostgreSQL database.

## Requirements

- Node.js 20 LTS (includes npm). Download from [nodejs.org](https://nodejs.org/).
- Docker Desktop, including Docker Compose, for the recommended local database.
  Download from [docker.com/products/docker-desktop](https://www.docker.com/products/docker-desktop/).
- Git and an editor such as Visual Studio Code (optional).

Alternatively, install PostgreSQL 16 locally and create a database/user matching
`server/.env`; Docker is not needed in that case.

## First-time setup

Run these commands from the repository root:

```sh
cp server/.env.example server/.env
cp client/.env.example client/.env
docker compose up -d db
cd server && npm install
cd ../client && npm install
```

The database container creates the tables and sample genres automatically on
first startup. The example environment values are for local development only;
change the JWT secret and database credentials before any shared or deployed use.

## Run the application

Open two terminals in the repository:

```sh
cd server
npm start
```

```sh
cd client
npm run dev
```

Open the Vite URL printed in the client terminal (normally
<http://localhost:5173>). The API listens on <http://localhost:3005>.
PostgreSQL runs on port `5432`.

Verify the API and seeded genres with:

```sh
curl http://localhost:3005/api/genres
```

To stop the database, run `docker compose down` from the repository root. Its
data remains in a Docker volume, so it will be available next time you start it.
To discard the local database and recreate it from the schema, use
`docker compose down -v`; this permanently deletes the database volume.

## Useful commands

Run the client production build and lint checks:

```sh
cd client
npm run build
npm run lint
```

## Troubleshooting

- **`node` or `npm` not found:** install Node.js 20 LTS, then reopen the terminal.
- **Database connection refused:** make sure Docker Desktop is running and run
  `docker compose up -d db`. Check readiness with
  `docker compose ps`.
- **Missing tables after changing the schema:** initialization SQL only runs for
  a new database volume. Back up any data you need, then recreate the local
  database with `docker compose down -v` followed by `docker compose up -d db`.
- **Client cannot reach the API:** confirm `client/.env` has
  `VITE_API_URL=http://localhost:3005` and restart the Vite server after editing it.

## Free deployment (demo)

One $0 setup is a [Vercel Hobby](https://vercel.com/pricing) static frontend,
a [Render Free](https://render.com/docs/free) Node API, and a
[Supabase Free](https://supabase.com/pricing) PostgreSQL database. Free-plan
quotas and terms can change; check each provider before deploying.

1. Create a Supabase project. In its SQL Editor, run `server/database/schema.sql`
   to create the tables and seed the genres. From **Connect**, copy the
   **Session pooler** connection details (Render's free service may be on an
   IPv4-only network; see
   [Supabase's connection guide](https://supabase.com/docs/guides/database/connecting-to-postgres)).
2. Deploy the API from this repository to Render as a **Web Service**, with
   root directory `server`, build command `npm install`, and start command
   `npm start`. Add these environment variables in Render:
   `DB_HOST`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`, `DB_PORT` from Supabase,
   `DB_SSL=true`, `JWT_SECRET` (a new long random value), `JWT_EXPIRATION=1d`,
   and `CLIENT_URL` set to the Vercel site URL. Render provides `PORT`.
3. Deploy the `client` directory to Vercel as a Vite project (build command
   `npm run build`, output directory `dist`). Set `VITE_API_URL` to the Render
   service URL, without a trailing slash. Redeploy after setting it.

Free services are suitable for demos, not guaranteed production hosting. The
Render API can sleep when idle, so the first request may take about a minute.
Supabase Free projects pause after a week of inactivity. Most importantly, this
app currently saves uploaded images on the API's local filesystem: Render Free
discards those files when the service restarts, sleeps, or redeploys. The app
can be demonstrated for free, but to keep uploaded photos reliably you must
integrate persistent object storage (for example Supabase Storage) and update
the upload/update/delete code to use it; a free Render web service has no
persistent disk.
