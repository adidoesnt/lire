# Lire

An iPhone app for tracking books: search or scan to add, shelve as want to read / reading / read / abandoned, rate and take notes. Built with SwiftUI and SwiftData.

- User stories: `docs/20261219_233055_user_stories.md` (v1 scope)
- Design: `docs/20261219_233229_design.md` (palette, screens)
- Data model: `docs/20261219_235859_data_model.md` (models, matching, search boundary)

## Layout
- `Packages/BookCore/` — models, services (Open Library client), business logic. Put new logic here. Has its own unit tests.
- `Lire/Sources/` — SwiftUI views and app entry point only. Keep views thin.
- `Lire/Tests/` — app-level tests.
- `Project.swift` — Tuist project definition. Edit this, never the generated `.xcodeproj`.
- `Tuist/Package.swift` — package dependencies.

## Commands
- `make setup` — after cloning or changing dependencies
- `make gen` — after adding/removing files or editing `Project.swift`
- `make test` — BookCore tests (fast). Run before saying a task is done.
- `make build` — build the app. Run after changing anything in `Lire/`.
- `make lint` — must pass before committing.

## Conventions
- SwiftData models must stay CloudKit-compatible: every property optional or with a default, no `@Attribute(.unique)`, all relationships optional.
- Every model has a stable `id: UUID`.
- `Book` (metadata) is separate from `Entry` (the user's status, dates, rating, notes).
- Books are matched by Open Library work ID and ISBN.
- Colours come from the theme (`Color.lire.*`) — never hard-code hex values in views. Every colour has a light and dark value.
- Use Swift concurrency (`async`/`await`), not Combine or completion handlers.
- New logic in BookCore gets a test.

## Don't
- Don't edit or commit `*.xcodeproj`, `*.xcworkspace` or `Derived/`.
- Don't add third-party dependencies without asking.
- Don't put API keys in the app. AI features will go through a backend proxy (not in v1).
