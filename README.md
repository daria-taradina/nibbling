# <img width="44" alt="Nibbling logo" src="https://github.com/user-attachments/assets/133bcb1e-b467-4e1f-9e08-e039431ae077" /> Nibbling

A daily bite-sized coding quiz app. Answer 5 questions, earn XP, keep a streak, share your result. COMP 490/L Senior Design Project.

<img width="3290" height="1696" alt="image" src="https://github.com/user-attachments/assets/35baab95-9336-4b69-8236-d6387e703599" />

## Tech stack

| Layer | Choice |
|---|---|
| Frontend | Next.js 15 (App Router), TypeScript, Tailwind CSS v4 |
| Backend | Spring Boot 4, Java 25, Maven |
| Database | PostgreSQL (Neon — free tier works fine) |
| Frontend hosting | Vercel |
| Backend hosting | Render |

## Repo structure

```
nibbling/
  client/   # Next.js frontend
  server/   # Spring Boot API
```

---

## Local setup

### Prerequisites

- Node.js LTS
- Java 25 JDK
- A PostgreSQL instance — Neon free tier or a local install both work

### 1. Database

Create a database and user. In psql or pgAdmin:

```sql
CREATE DATABASE nibbling;
CREATE USER nibbling WITH PASSWORD 'devpassword';
GRANT ALL PRIVILEGES ON DATABASE nibbling TO nibbling;
```

Then connect to the `nibbling` database and run:

```sql
GRANT ALL ON SCHEMA public TO nibbling;
```

Required on Postgres 15+ which locks the public schema by default.

The app uses `ddl-auto=update`, so Hibernate creates and updates all tables on startup, and the question bank is loaded automatically right after (see "Seed questions" below). No manual SQL needed.

### 2. Backend environment variables

Nothing is hardcoded in `application.properties`. Set these before running:

| Variable | Description | Default |
|---|---|---|
| `DB_URL` | JDBC URL | — required |
| `DB_USERNAME` | DB user | — required |
| `DB_PASSWORD` | DB password | — required |
| `JWT_SECRET` | Base64 secret, min 32 bytes | — required |
| `JWT_EXPIRATION_MS` | Token lifetime in ms | `3600000` (1 h) |
| `FRONTEND_URL` | Next.js app URL (for OAuth redirects and test email links) | `http://localhost:3000` |
| `CORS_ALLOWED_ORIGINS` | Comma-separated allowed origins | `http://localhost:3000` |
| `GITHUB_CLIENT_ID` | GitHub OAuth app client ID | `not-set` (OAuth disabled) |
| `GITHUB_CLIENT_SECRET` | GitHub OAuth app secret | `not-set` |
| `DISCORD_CLIENT_ID` | Discord OAuth app client ID | `not-set` |
| `DISCORD_CLIENT_SECRET` | Discord OAuth app secret | `not-set` |
| `GOOGLE_CLIENT_ID` | Google OAuth client ID | `not-set` |
| `GOOGLE_CLIENT_SECRET` | Google OAuth client secret | `not-set` |
| `EMAIL_AUTH_ENABLED` | Email + password login for local testing (`false` = endpoints return 404) | `true` |
| `SEED_ON_STARTUP` | Load `server/src/main/resources/data/*.sql` on startup | `true` |

**VS Code** — set these in `server/.vscode/launch.json` under the `"env"` key. This file is gitignored so secrets stay local:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "type": "java",
      "name": "ServerApplication",
      "request": "launch",
      "mainClass": "com.nibbling.server.ServerApplication",
      "env": {
        "DB_URL": "jdbc:postgresql://localhost:5432/nibbling",
        "DB_USERNAME": "nibbling",
        "DB_PASSWORD": "devpassword",
        "JWT_SECRET": "<generate — see below>",
        "JWT_EXPIRATION_MS": "3600000"
      }
    }
  ]
}
```

Generate a `JWT_SECRET` (the app refuses to start with fewer than 256 bits):

```powershell
[Convert]::ToBase64String((1..32 | ForEach-Object { Get-Random -Maximum 256 }))
```

**IntelliJ** — Run → Edit Configurations → Environment variables.

### 3. Run the backend

```bash
cd server
./mvnw spring-boot:run    # or mvnw.cmd on Windows
```

Runs at `http://localhost:8080`. On first run Hibernate creates all tables automatically.

### 4. Seed questions (automatic)

Seed data lives in `server/src/main/resources/data/` and runs **automatically on every startup**, in filename order, after Hibernate creates the tables:

| File | What it does |
|---|---|
| `00_schema_patches.sql` | Small schema fixes Hibernate can't make on an existing DB (nullable `users.email`, `TEXT` question columns, unique indexes the upserts need) |
| `01_questions_starter.sql` | The original 12 questions |
| `02_questions_more.sql` | 113 more questions. Together: 50 easy, 50 medium, 25 hard = **25 days** with no repeats |

Every statement is an upsert keyed by `slug`, so restarting is safe and edits to a question are applied in place. To add more days, add a new file such as `03_questions_more.sql` in the same format: each day needs 2 easy, 2 medium and 1 hard question. Set `SEED_ON_STARTUP=false` to skip seeding.

You can still run a file by hand if you want: `psql "<connection-string>" -f server/src/main/resources/data/02_questions_more.sql`.

If your `attempts` table was created by an older Hibernate run and is missing its unique constraint, add it once:

```sql
ALTER TABLE attempts ADD CONSTRAINT uq_attempt_user_day UNIQUE (user_id, puzzle_date);
```

### 5. Frontend environment variables

Create `client/.env.local`:

```
NEXT_PUBLIC_API_URL=http://localhost:8080
# Optional: hide the email/password test login (default: shown)
# NEXT_PUBLIC_EMAIL_AUTH=false
```

### 6. Run the frontend

```bash
cd client
npm install
npm run dev
```

Runs at `http://localhost:3000`.

---

## Sign-in

There's no sign-up form. Players sign in with **GitHub, Discord or Google**, and the account is created automatically the first time. Accounts are matched by the provider's user id, so accounts without an email (for example Discord accounts made with a phone number) work too. If a provider shares a *verified* email that already belongs to a Nibbling account, the two are linked.

**Email + password is kept for local testing only.** Use "Create a test account" on the login page. Nothing is emailed (Resend was removed): verification and password-reset links are printed in the server console, e.g.

```
[email not sent - local testing] Password reset for you@example.com: http://localhost:3000/reset-password?token=...
```

To turn email login off later, set `EMAIL_AUTH_ENABLED=false` on the server and `NEXT_PUBLIC_EMAIL_AUTH=false` on the frontend.

### OAuth setup

Each provider works once its client ID and secret are set. Without them the server still starts; that button just won't complete. For production, register the same paths on your Render URL (e.g. `https://<service>.onrender.com/login/oauth2/code/github`) and set `FRONTEND_URL` to your Vercel URL.

**GitHub**: create an OAuth app at github.com/settings/developers. Callback URL: `http://localhost:8080/login/oauth2/code/github`

**Discord**: create an application at discord.com/developers. Redirect URL: `http://localhost:8080/login/oauth2/code/discord`

**Google**: in Google Cloud Console, go to APIs & Services, set up the OAuth consent screen (External), then Credentials > Create credentials > OAuth client ID > Web application. Authorized redirect URI: `http://localhost:8080/login/oauth2/code/google`. While the consent screen is in "Testing" mode, only the test users you add can sign in; publish it to let anyone in. Only the basic `profile` and `email` scopes are used.

---

## Keep the backend awake

Render's free plan puts the API to sleep after 15 minutes without traffic, and the next visitor waits about a minute for it to wake up. `GET /api/health` is a public, lightweight endpoint (it doesn't touch the database) for something to ping:

1. **UptimeRobot (main option):** sign up free at uptimerobot.com, then Add New Monitor > HTTP(s) > URL `https://<service>.onrender.com/api/health`, interval 5 minutes. You also get an email if the API goes down.
2. **GitHub Actions (backup, already in the repo):** `.github/workflows/keep-alive.yml` pings every 10 minutes. Turn it on by adding a repository variable: Settings > Secrets and variables > Actions > Variables > `BACKEND_URL` = `https://<service>.onrender.com`. GitHub can run scheduled jobs late and pauses them after 60 days without commits, so don't rely on it alone.

One free service running all month fits inside Render's 750 free instance hours, but a second always-on free service in the same workspace would not.

Optional: in Render, set the service's Health Check Path to `/api/health`.

---

## API overview

All endpoints under `/api/challenges/*` and `/api/auth/me` require a valid JWT in the `Authorization: Bearer <token>` header.

### Health

```
GET  /api/health                                                  → 200 { "status": "ok" }   (public)
```

### Auth

OAuth sign-in starts at `/oauth2/authorization/{github|discord|google}` (a full-page link, not a fetch). The email endpoints below are for local testing and return 404 when `EMAIL_AUTH_ENABLED=false`.

```
POST /api/auth/register            { username, email, password }  → 201 AuthResponse
POST /api/auth/login               { email, password }            → 200 AuthResponse
POST /api/auth/forgot-password     { email }                      → 200
POST /api/auth/reset-password      { token, newPassword }         → 200
POST /api/auth/verify-email        { token }                      → 200
POST /api/auth/resend-verification { email }                      → 200
GET  /api/auth/me                                                 → 200 UserSummary
```

`AuthResponse`: `{ accessToken, tokenType, expiresInMs, user: { id, username, emailVerified } }`

### Daily quiz

```
GET  /api/challenges/today           → TodayResponse (NOT_STARTED / IN_PROGRESS / SUBMITTED)
POST /api/challenges/today/start     → TodayResponse
PUT  /api/challenges/today/draft     { answers }   → SaveDraftResponse
POST /api/challenges/today/submit    { answers? }  → TodayResponse
POST /api/challenges/today/share                   → ShareResultView
```

### Stats & calendar

```
GET  /api/challenges/stats              → StatsResponse (XP, level, streaks, this week)
GET  /api/challenges/calendar?month=    → CalendarResponse (per-day results for a month)
```

### Share (public — no auth required)

```
GET  /api/share/{token}  → ShareResultView
```

---

## Game mechanics

**Scoring** — 5 questions per day (2 easy, 2 medium, 1 hard). Each correct answer earns 5 XP, so a perfect quiz is 25 XP. Tier is determined by weighted score:

| Score | Tier |
|---|---|
| ≥ 90% | 🍱 Feast |
| ≥ 60% | 🍙 Meal |
| < 60% (but answered) | 🍡 Snack |
| No answers | Miss (0 XP) |

**Streak bonus** — +25 XP every 7-day streak milestone (7, 14, 21…).

**Levels**

| Level | Name | XP needed |
|---|---|---|
| 1 | Hatchling | 0 |
| 2 | Learner | 100 |
| 3 | Coder | 300 |
| 4 | Developer | 600 |
| 5 | Code Master | 1000 |

**Puzzle day** — resets at midnight Pacific time (America/Los_Angeles), Wordle-style. An attempt not submitted by midnight is auto-submitted with whatever answers were saved.

---

## Schema notes

The app uses `ddl-auto=update` (Hibernate manages the schema). Flyway migrations in `server/src/main/resources/db/migration/` exist as documentation and for future use but are currently disabled. Fixes Hibernate can't apply to an existing database go in `server/src/main/resources/data/00_schema_patches.sql`, which runs on every startup.

Tables created on first run: `users`, `auth_tokens`, `oauth_accounts`, `questions`, `question_options`, `daily_challenges`, `daily_challenge_questions`, `attempts`, `attempt_answers`.

---

## 💚 Contributors

<table>
  <tr>
    <td align="center" width="340">
      <a href="https://github.com/daria-taradina">
        <img src="https://github.com/daria-taradina.png?size=150" width="90" alt="Daria Taradina" />
      </a>
      <br /><br />
      <a href="https://github.com/dariatarad">
        <img src="https://img.shields.io/badge/dariataradina-e8b4d0?style=for-the-badge&logo=github&logoColor=333" />
      </a>
      <br />
      <sub></sub>
    </td>
    <td align="center" width="340">
      <a href="https://github.com/realfarshadazam-lab">
        <img src="https://github.com/realfarshadazam-lab.png?size=150" width="90" alt="Farshad Azam" />
      </a>
      <br /><br />
      <a href="https://github.com/realfarshadazam-lab">
        <img src="https://img.shields.io/badge/realfarshadazamlab-7DD17D?style=for-the-badge&logo=github&logoColor=333" />
      </a>
      <br />
      <sub></sub>
    </td>
  </tr>
</table>
