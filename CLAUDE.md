# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Quizolve is a quiz platform: a Vue 3 SPA backed by a Laravel 11 JSON API, both served from this repo. README.md covers features, configuration variables, difficulty-level rules and deployment.

## Commands

First-time setup:

```bash
composer install && npm ci
cp .env.example .env && php artisan key:generate
touch database/database.sqlite && php artisan migrate && php artisan storage:link
```

A new database has no categories, and every quiz needs one; README.md has the tinker commands for adding a category and promoting an admin.

```bash
composer run dev                         # server (127.0.0.1:8001), queue, logs and Vite together
npm run build                            # production frontend build
php artisan test                         # all tests
php artisan test --filter=test_name      # single test
./vendor/bin/pint path/to/File.php       # format PHP
php artisan route:list --path=api        # list API endpoints
```

- Tests need a `.env` with `APP_KEY`. Only Laravel's example tests exist.
- **`phpunit.xml` does not override the database** (the in-memory SQLite lines are commented out), so a test using `RefreshDatabase` would wipe the database configured in `.env`.
- Much of the existing PHP does not pass Pint, so running it repo-wide creates a large unrelated diff. Limit it to files you mean to reformat.
- There is no JavaScript linter or test runner.

## Architecture

### Request flow

`routes/web.php` ends in a catch-all that returns the SPA shell (`resources/views/index.blade.php`); vue-router takes over from there. The public pages declared above it go through `WebController`, which checks the User-Agent: crawlers get server-rendered Blade from `resources/views/seo/`, everyone else gets the shell. A change to a public page's content or URL may therefore need making in both the Vue view and the `seo/` template, plus the sitemap in `WebController`.

`routes/api.php` holds the JSON API. Login, register and logout are not in it: Fortify registers them under the `/api` prefix, and `FortifyServiceProvider` defines their JSON responses. Literal routes such as `/quizzes/random` sit alongside `/quizzes/{id}/...`, so watch the order when adding routes.

### Auth state

Authentication uses Sanctum session cookies. The frontend keeps `userData` in `authStore` (mirrored to localStorage), and `isLoggedIn` just means `userData` is set. The router guard and the axios 401 interceptor are both in `App.vue`, not in `router/index.js`.

Registration has two steps: Fortify creates the `User`, then `/user-setup` creates the `UserDetail` row (points, level, grade, avatar, preferences). The guard forces users through setup, but only on the client. Backend code that reads `UserDetail` can meet a user who has none.

### IDs

Quizzes, blogs and users have a random six-digit `display_id`, used in URLs and most API parameters. Controllers resolve it to the internal `id`, which foreign keys use. Do not pass a route `{id}` to `find()` without checking which one it is.

### Quizzes

- **Types** are `multiple_options` and `guess_and_type`. `items_pick` is unfinished: there is code for it, but `QuizController::create` rejects it. Each type has its own player in `resources/js/views/Play/`, its own payload key in the editor (`mto_data`, `gat_data`) and its own branch in `QuizController::do_edit`.
- **Question content** is JSON in the `questions.content` text column, with a shape that depends on the type. It is encoded and decoded by hand, not with Eloquent casts; `quizzes.configuration`, `answers.content` and `user_details.preference` work the same way. `quizzes.tags` is a ` | `-separated string.
- **Difficulty levels** are the strings `level_one` to `level_four`. They are concatenated into column names (`points_level_one`, `total_attempts_level_one`), so they must match across the frontend, validation and schema.
- **Scoring happens in the browser.** `play_quiz` sends the correct answers to the client, the player component enforces the level rules, and `do_submit_quiz_results` trusts the submitted score. The server then works out points and level, and updates the per-question counters and `user_quiz_attempts`. Submissions from the quiz's owner return early and record nothing.
- **Visibility:** public listings must filter on both `private = 0` and `status = 'published'`.

Points, level and grade thresholds are in `app/Helpers/Helpers.php`. Composer does not autoload it; `QuizController` pulls it in with `require_once`, and any other class using those functions must do the same. Grade names are on the frontend, in `resources/js/utils/utils.js`.

### Frontend conventions

- Axios's base URL is `VITE_API_URL` (already ending in `/api`), so call `axios.get('/quizzes/latest')`. The value is fixed at build time.
- Show flash messages through `messageStore` (`setMessage` and `setType`).
- Helpers registered in `app.js` are available in templates with a `$` prefix, e.g. `$createSlug`.
- `categories.color_class` holds a Tailwind class from the database, so any new colour must be added to the `safelist` in `tailwind.config.js`.

### Email

The templates in use are in `resources/views/emails/`, sent by the classes in `app/Notifications/`. `app/Mail/` and `resources/views/mail/` are not used.

### Production-only behaviour

`ForceHttps` redirects and `SecurityHeaders` sends the CSP and HSTS only when `APP_ENV=production`. A new third-party resource that works locally can still be blocked by the CSP in production.
