# AGENTS.md

## What This Is

Jaspr static-site for **Pani Aayo!** (`com.brainoutofbounds.paniaayo`) — Kathmandu Valley water distribution schedules, alerts, and live tap reports, backed by the `nepal_water_distribution` FastAPI server. **Not Flutter.** Dart web framework with server-side pre-rendering and client hydration. Deployed to Cloudflare Pages via GitHub Actions.

## Commands

```bash
dart pub get                     # install deps
jaspr serve                      # dev server at localhost:8080
dart run jaspr_cli:jaspr build   # output to build/jaspr/
dart analyze                     # lint (0 errors, 0 warnings)
```

## Architecture

- **Rendering:** Static mode (`jaspr: mode: static` in `pubspec.yaml`). Server pre-renders HTML; client hydrates interactive parts.
- **Entry points:** `lib/main.server.dart` (SSR/pre-render), `lib/main.client.dart` (browser hydration). Don't edit `*.options.dart` — they're generated.
- **Routing:** `lib/app.dart` — `jaspr_router` with `Route()` declarations.
- **Styling:** CSS-in-Dart via `@css` annotations on public top-level getters. Global styles in `lib/constants/theme.dart`.
- **Deployment:** `.github/workflows/deploy.yml` builds `build/jaspr/` and deploys to Cloudflare Pages on push to `master`.

## Routes

- `/` — Landing page with links to legal pages
- `/privacy-policy` — Privacy Policy
- `/terms-and-conditions` — Terms and Conditions

## Root Mirrors

Keep these in sync with `lib/pages/privacy_policy_page.dart` and `lib/pages/terms_and_conditions_page.dart` whenever legal copy changes:

- `PRIVACY_POLICY.md` / `TERMS_AND_CONDITIONS.md`
- `privacy-policy.html` / `terms-and-conditions.html` (standalone HTML mirrors)

## Key Conventions

- `dart analyze` runs clean (0 errors, 0 warnings).
- `@css` annotations MUST be on public top-level getters (not private classes/members).
- Pages are in `lib/pages/`. Shared nav is inlined in each page.
- Assets go in `web/` directory.
