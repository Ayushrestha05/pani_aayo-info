# Pani Aayo! — Info Site

Static informational and product launch website for **Pani Aayo!** (`com.brainoutofbounds.paniaayo`), an independent citizen utility for viewing Kathmandu Valley water distribution schedules, public notices, helplines, arrival alerts, and live community tap reports.

Backed by the `nepal_water_distribution` FastAPI server. Built with **Jaspr** (`mode: static`) — server-side pre-rendered HTML with client hydration — and deployed to Cloudflare Pages via GitHub Actions.

## Routes

- `/` — Product launch landing page
- `/privacy-policy` — Privacy Policy
- `/terms-and-conditions` — Terms and Conditions

## Tech Stack

- **Framework:** [Jaspr](https://jaspr.site/) (`^0.24.0-beta.3`, `mode: static`)
- **Routing:** `jaspr_router` (`^0.10.0-beta.3`)
- **Language:** Dart (`>=3.10.0 <4.0.0`)
- **Styling:** CSS-in-Dart via `@css` annotations on public top-level getters
- **Deployment:** Cloudflare Pages (`.github/workflows/deploy.yml` on pushes to `master`)

## Getting Started

```bash
# Install dependencies
dart pub get

# Start local dev server at http://localhost:8080
dart run jaspr_cli:jaspr serve

# Build static output into build/jaspr/
dart run jaspr_cli:jaspr build

# Run static analysis (must report 0 errors, 0 warnings)
dart analyze
```

## Project Structure

```text
.
├── lib/
│   ├── app.dart                           # Router & landingStyles (@css)
│   ├── constants/
│   │   └── theme.dart                     # Global base styles (@css)
│   ├── main.client.dart                   # Browser hydration entry point
│   ├── main.client.options.dart           # Generated — do not edit
│   ├── main.server.dart                   # Static pre-render entry point, Document shell & SEO meta
│   ├── main.server.options.dart           # Generated — do not edit
│   └── pages/
│       ├── landing_page.dart              # Launch landing page (/)
│       ├── privacy_policy_page.dart       # Privacy Policy (/privacy-policy)
│       └── terms_and_conditions_page.dart # Terms & Conditions (/terms-and-conditions)
├── web/                                   # Static assets
├── PRIVACY_POLICY.md                      # Markdown mirror of Privacy Policy
├── TERMS_AND_CONDITIONS.md                # Markdown mirror of Terms & Conditions
├── privacy-policy.html                    # Standalone HTML mirror of Privacy Policy
├── terms-and-conditions.html              # Standalone HTML mirror of Terms & Conditions
└── .github/workflows/deploy.yml           # Build & deploy to Cloudflare Pages
```

## Conventions

- Do **not** manually edit generated `*.options.dart` files.
- Keep `@css` annotations on public top-level getters only (never on private classes or members).
- Keep root legal mirrors (`PRIVACY_POLICY.md`, `TERMS_AND_CONDITIONS.md`, `privacy-policy.html`, `terms-and-conditions.html`) in sync whenever legal copy changes in `lib/pages/privacy_policy_page.dart` or `lib/pages/terms_and_conditions_page.dart`.
- Run `dart analyze` before pushing and ensure 0 errors and 0 warnings.

## Disclaimer

**Pani Aayo! is an independent, unofficial citizen utility.** It is not affiliated with, endorsed by, sponsored by, or officially operated by Kathmandu Upatyaka Khanepani Limited (KUKL) or the Government of Nepal. Water schedule and notice data is parsed from publicly available KUKL publications (`kukl.org.np`).

## Contact

- **Email:** [brainoutofbounds@gmail.com](mailto:brainoutofbounds@gmail.com)
- **GitHub Issues:** [https://github.com/Ayushrestha05/pani_aayo-info](https://github.com/Ayushrestha05/pani_aayo-info)
