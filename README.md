<p align="center"><a href="https://quizolve.com"><strong>quizolve.com</strong></a></p>

# Quizolve

**Your brain's best workout.** Quizolve is a web platform for creating, sharing and playing quizzes. Players pick a difficulty level, race the clock, earn points and compare their answers with everyone else's. Creators build quizzes in the browser and see how they are being played.

It is a Vue 3 single-page application backed by a Laravel 11 JSON API, both served from this repository.

## Features

**Playing**
- Two quiz types: **Multiple options** and **Guess and type**
- Four difficulty levels per quiz, with optional time limits, attempt limits and question shuffling
- Guests can play public quizzes; signed-in users also earn points and keep a play history
- Per-question success rates, filterable by difficulty level
- Likes and dislikes, star ratings, comments and related quizzes

**Finding quizzes**
- Latest, featured and explore lists, plus a random quiz for signed-in users
- Search by keyword, category, subcategory, type, time limit, points eligibility and date
- *Handpicked* quizzes based on the categories and subcategories in your preferences

**Creating**
- Quiz editor with drafts, optional rich-text questions, image uploads, tags and subcategories
- Private quizzes, hidden results, locking, and configurable points per level
- *Contributions* area listing your quizzes and blog posts, and the plays on your quizzes

**Accounts and administration**
- Registration, login, password reset by email, profile, avatar and preferences
- Admin dashboard for quizzes, featured quizzes, users, blog posts and contact messages
- Blog with comments
- Server-rendered pages for search and social crawlers, and an XML sitemap

### Difficulty levels

| Level | Multiple options | Guess and type | Default points |
| --- | --- | --- | --- |
| 1 | Can skip questions; wrong answers don't end the quiz | Guess any answer in any order | 6 |
| 2 | No skipping; wrong answers don't end the quiz | Move freely between hints | 7 |
| 3 | Can skip questions; a wrong answer ends the quiz | Answer in strict order | 9 |
| 4 | No skipping; a wrong answer ends the quiz | Submit each answer; it must be correct | 10 |

### Points, levels and grades

- **Points** come from playing quizzes that have points enabled, in proportion to the score. Points raise your **level** (1–30). A quiz can reduce the points awarded on repeat attempts; by default only the first attempt counts. Playing your own quiz earns nothing.
- **Activity points** come from taking part (playing, creating, rating, reacting, commenting, blogging) and raise your **grade**, from *Newbie* to *Elite*.

The thresholds are defined in `app/Helpers/Helpers.php`.

## Tech stack

| Layer | Technology |
| --- | --- |
| Backend | PHP 8.2+, Laravel 11, Fortify (authentication), Sanctum (cookie-based SPA sessions), Intervention Image |
| Frontend | Vue 3, Vue Router, Pinia, Tailwind CSS 3, Tiptap (rich text), Cropper.js, Axios |
| Build | Vite 6 |
| Database | MySQL/MariaDB, or SQLite for local development |
| Services | SMTP for email, Google reCAPTCHA v3 on the contact form |

## Getting started

### Requirements

- PHP 8.2 or later with the GD extension and a PDO driver for your database (`pdo_mysql` or `pdo_sqlite`)
- Composer 2
- Node.js 20 or later, and npm

### Installation

1. Clone the repository and install the dependencies:

   ```bash
   git clone https://github.com/MuhammadAnasP/quizolve.git
   cd quizolve
   composer install
   npm ci
   ```

2. Create your local environment file. This replaces any existing `.env`:

   ```bash
   cp .env.example .env
   ```

3. In `.env`, change `APP_URL` and add the other variables, which are not in `.env.example`:

   ```dotenv
   APP_URL=http://127.0.0.1:8001
   APP_FRONTEND_URL=http://127.0.0.1:8001/
   VITE_API_URL=http://127.0.0.1:8001/api
   SERVER_PORT=8001
   RECAPTCHA_SECRET=
   ```

4. Set up the database. The default is SQLite; create its file with:

   ```bash
   touch database/database.sqlite
   ```

   To use MySQL or MariaDB instead, create an empty database, set `DB_CONNECTION=mysql` and fill in the other `DB_*` values.

5. Generate the application key, create the tables and link the upload directory:

   ```bash
   php artisan key:generate
   php artisan migrate
   php artisan storage:link
   ```

6. Add at least one category. A new database has none, and every quiz needs one:

   ```bash
   php artisan tinker --execute="App\Models\Category::create(['title' => 'General knowledge', 'color_class' => 'bg-blue-600']);"
   ```

   `color_class` should be one of the background classes in the `safelist` in `tailwind.config.js`.

### Running locally

```bash
composer run dev
```

This starts the Laravel server, queue listener, log viewer and Vite together. Open <http://127.0.0.1:8001>.

The log viewer (Laravel Pail) needs the `pcntl` extension, which is not available on Windows. There, run these in two terminals instead:

```bash
php artisan serve
```

```bash
npm run dev
```

### Creating an admin

Register through the site and complete the profile setup, then promote the account:

```bash
php artisan tinker --execute="App\Models\User::where('email', 'you@example.com')->update(['admin' => 1]);"
```

Log out and back in. The dashboard is at `/dashboard`.

## Configuration

These are the settings specific to Quizolve. The rest are standard Laravel options.

| Variable | Purpose |
| --- | --- |
| `APP_URL` | Base URL of the site. Also used for uploaded file URLs and to trust the domain for login sessions. |
| `APP_FRONTEND_URL` | Base URL for links in password reset emails. **Must end with `/`.** |
| `VITE_API_URL` | API base URL used by the frontend, ending in `/api`. Read at build time, so rebuild after changing it. |
| `SERVER_PORT` | Port used by `php artisan serve`. |
| `SANCTUM_STATEFUL_DOMAINS` | Optional. Comma-separated domains allowed to use cookie sessions, if the defaults in `config/sanctum.php` don't cover yours. |
| `RECAPTCHA_SECRET` | reCAPTCHA v3 secret key. The contact form rejects submissions without a valid one. |
| `MAIL_*` | Mail settings. With `MAIL_MAILER=log`, emails are written to `storage/logs/laravel.log`. |

The reCAPTCHA **site** key is hard-coded in `resources/views/index.blade.php` and `resources/js/views/Contact.vue`. Change both to use your own key.

Never commit real credentials or database dumps.

## Project structure

```text
app/
  Actions/Fortify/      Registration and password logic
  Helpers/Helpers.php   Points, level and grade rules
  Http/Controllers/     API controllers; WebController serves the SPA, crawler pages and sitemap
  Http/Middleware/      Admin check and security middleware
  Models/               Eloquent models
  Notifications/        Welcome and password reset emails
database/migrations/    Database schema
resources/
  js/components/        Reusable Vue components
  js/router/            Client-side routes
  js/store/             Pinia stores (auth, flash messages)
  js/views/             Pages, grouped by feature
  views/                SPA shell, crawler pages, email and sitemap templates
routes/
  api.php               JSON API (prefixed with /api)
  web.php               Crawler-aware pages, sitemap and SPA fallback
```

## API overview

All endpoints are prefixed with `/api`. Authentication uses session cookies, so request `/sanctum/csrf-cookie` first if you call the API from outside the app's own pages. The full list is in `routes/api.php`, or run `php artisan route:list --path=api`.

| Area | Example endpoints | Access |
| --- | --- | --- |
| Authentication | `POST /register`, `POST /login`, `POST /logout`, `POST /forgot-password` | Public, except logout |
| Browse quizzes | `GET /quizzes/latest`, `/quizzes/featured`, `/quizzes/explore`, `/quizzes/search` | Public |
| Play | `GET /quizzes/{id}/play`, `POST /quizzes/{id}/submit`, `GET /quizzes/{id}/stats` | Public |
| Create and interact | `POST /quizzes/create`, `POST /quizzes/{id}/edit`, `/react`, `/rate`, `/comments` | Signed in |
| Profile and history | `GET /my_profile`, `/settings`, `/contributions`, `/participations` | Signed in |
| Blog | `GET /blogs`, `GET /blogs/{id}`; `POST /blogs/create` | Public to read, signed in to write |
| Administration | `/dashboard/*` | Admin |

`{id}` for quizzes, blog posts and users is generally the public `display_id`, not the database primary key.

## Testing and code style

```bash
php artisan test
```

```bash
./vendor/bin/pint
```

The test suite currently contains only Laravel's example tests.

## Deployment

With production values in `.env` (`APP_ENV=production`, `APP_DEBUG=false`), run:

```bash
composer install --no-dev --optimize-autoloader
npm ci
npm run build
php artisan migrate --force
php artisan storage:link
php artisan config:cache
```

Point the web server at the `public/` directory.

## Known issues

- **The frontend fails to load or build on case-sensitive file systems**, such as Linux. Seven files import `TypeWriter.vue`, but the component is named `Typewriter.vue`. Correct the imports to build there.
- **`php artisan db:seed` fails.** The user factory still uses Laravel's default `name` column, which this schema does not have.
- **Google sign-in is unfinished.** The `/api/auth/google/*` endpoints depend on Laravel Socialite, which is not installed.
- **The "Items pick" quiz type is incomplete.** Parts of it exist in the code, but such quizzes cannot be created.
