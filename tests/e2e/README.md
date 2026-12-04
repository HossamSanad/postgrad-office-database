# Browser checks

`run.js` drives the portal in a headless Chromium browser with [Playwright](https://playwright.dev), role by role: visitor, student, admin, supervisor, examiner.
It registers new accounts, signs in with the demo accounts, fills in the forms and checks what the pages show afterwards.
It has 53 checks. It also checks that each role is kept out of the other roles' pages.

`screenshots.js` takes the pictures in `docs/screenshots/`.

## Run

The checks need the portal running on a database that was just loaded with the demo data.
They change that data: they cancel a thesis, issue a payment and so on. Start from a fresh database each time.

```bash
# from the repository root: a fresh database and the portal
docker compose down -v
docker compose up --build -d

cd tests/e2e
npm install
npx playwright install chromium
PORTAL_URL=http://localhost:8080 node screenshots.js   # optional, before run.js
PORTAL_URL=http://localhost:8080 node run.js
```

`run.js` prints one line per check and a summary per role. It exits with 1 if a check failed.

Settings, as environment variables:

| Variable | Default | Meaning |
| --- | --- | --- |
| `PORTAL_URL` | `http://localhost:8080` | Where the portal runs |
| `DEMO_PASSWORD` | `Postgrad#2026` | Password of the demo accounts |

The checks find controls by the end of their id, so they do not depend on the id prefix, which Mono and IIS build a little differently.
