# LoonieTracker: agent instructions

The folder is `LoonieLedger`; the app and the GitHub repo are `LoonieTracker`.

Read these before you start:
- `README.md` for the layout, commands and release steps
- `CONTEXT.md` for the glossary. Use its terms exactly, in code and in the UI.
- `LoonieLedger.md` for requirements. Check it before removing or changing a feature.
- `docs/adr/` for decisions already made. Reversing one needs the owner's approval.

This repo is public. Everything committed or written on an issue uses invented people, accounts and amounts.

## Build, test, run
- Tests: `scripts/test.sh`. One package: `swift test --package-path Packages/LoonieCore --filter SmokeTests`.
- Build and open: `scripts/run.sh`. It quits a running copy first and opens the owner's real database.
- Try a build on made-up data: seed a database with `DemoSeeder` and open it with `-databasePath` (commands in `README.md`, "Website screenshots").

The database in `~/Library/Application Support/LoonieTracker` holds the owner's real transactions. Agent trial runs and screenshots use a seeded database.

## Release facts
For the `release-mac-app` skill:
- Version: `MARKETING_VERSION` in `App/LoonieTracker.xcodeproj/project.pbxproj`, in both configurations.
- Publish: `scripts/release.sh publish X.Y.Z <notes file>`. It sets the version, signs, notarises, tags and publishes. Don't tag or create the release by hand.
- Test DMG: `scripts/release.sh build` writes a signed, notarised `build/dist/LoonieTracker.dmg` and publishes nothing.
- The version is typed into `site/index.html`. Update it there before publishing.
- 1.0.0 isn't notarised. In the same commit as the next version, remove the "isn't notarized" and Open Anyway text from `site/index.html` and `README.md`, then delete this line.

## Rules
- Screens call `LoonieCore` only. Features go in `LoonieTracker+<Feature>.swift`, with a test.
- Money is integer CAD cents.
- The app makes no network calls.
- A database change is a new file under `Database/Migrations/`, appended to `Migrations.all`. Shipped migrations stay as they are.
- A Statement that fails to load becomes a Reader fixture through `record-fixture`. Read the JSON for personal details before committing it. The PDF itself stays out of the repo.

## Decisions
- The look is Investment Tracker's ("Meridian", in `Theme.swift`). Keep the two apps alike.
- Changing a transaction's Category leaves Rules as they are. The app then offers to teach a Rule.
- Creating a Rule and creating a Category are separate actions.
- The Rules screen lists merchants that have no Rule, each with "Create Rule…". It was removed once and restored.

Record a new lasting decision here in one line. If it needs its reasons, write `docs/adr/NNNN-<slug>.md`.
