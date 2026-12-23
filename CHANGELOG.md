# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [55259e3] - 2026-12-23 22:35:44 IST

- **Progression**: `399b613` --> `55259e3`
- **Old Commit Hash**: `399b613`
- **New Commit Hash**: `55259e3`
- **Timestamp (IST)**: `2026-12-23 22:35:44 IST`
- **Commit Message**: `commit`

### Progression Summary
Implemented Milestone M2: bundled read-only catalogue of 10 categories and 17 government services sourced only from official gov.in, nic.in and tn.gov.in pages checked on 2026-12-23; 16 entries marked `verified` and 1 (`PMAY-Gramin`) marked `needsVerification`, with unconfirmed details explicitly labelled "Needs verification" and no fabricated fees, deadlines or document checklists.
Added immutable reference models, an offline `ReferenceDataRepository`, device-local favourites and recently viewed state, a searchable/filterable/sortable Services directory, a Service Details screen with official steps, documents, sources and `url_launcher` portal opening, plus disclaimer and "never submits for you" notices.
Replaced M1 demo placeholders on the dashboard, wired the Favourites tab, and extended widget tests to 5 passing tests.
Captured a genuine light-theme Services screenshot with Chrome CDP (`assets/screenshots/02-services.png`, 101,194 bytes) and increased the post-click settle delay in `setup/capture_screenshot.py`.
Verified with `flutter analyze` (no issues), `flutter test` (5/5 passed) and `flutter build web --release --no-wasm-dry-run` (succeeded).

---
## [8cbac20] - 2026-12-23 22:01:59 IST

- **Progression**: `cb1e0ba` --> `89111a4` --> `8cbac20`
- **Old Commit Hash**: `cb1e0ba`
- **New Commit Hash**: `8cbac20`
- **Timestamp (IST)**: `2026-12-23 22:01:59 IST`
- **Commit Message**: `feat(m1): build Applya UI foundation, themes, onboarding and dashboard`

### Progression Summary
Built Milestone M1: Applya branding, animated splash, 3-slide onboarding, Material 3 light/dark themes, responsive 5-tab navigation shell, and the dashboard with demo-labelled placeholders.
Added About Applya, Privacy Policy, reusable design-system widgets, Tamil ARB localization preparation, and corrected the Android package ID to `com.applya.app`.
Captured a genuine light-theme dashboard screenshot with Chrome CDP (`assets/screenshots/01-dashboard.png`) and added the capture helper in `setup/capture_screenshot.py`.
Verified with `flutter analyze` (no issues), `flutter test` (3/3 passed), and `flutter build web --release` (succeeded).

### Keylogger Report
No keylogger was used and no keystrokes were collected or reviewed for this checkpoint, in compliance with project privacy rules.
Work consisted of implementing M1 screens, theme/routing infrastructure, widget tests, and genuine browser screenshot capture.
All staged source files correspond to M1 changes; an unrelated screenshot file in `assets/screenshots/` was left unstaged and untouched.
No keylogger log files were read or generated as part of this workflow.

---
## [cb1e0ba] - 2026-12-23 21:28:49 IST

- **Progression**: `da0a8cf` --> `b5010bc` --> `cb1e0ba`
- **Old Commit Hash**: `da0a8cf`
- **New Commit Hash**: `cb1e0ba`
- **Timestamp (IST)**: `2026-12-23 21:28:49 IST`
- **Commit Message**: `chore: scaffold Flutter project structure for Applya`

### Progression Summary
Initialized a new Flutter project in `Source-Code/` (`applya`, `com.applya.app`, Android/Web) and added the approved clean-architecture folder skeleton.
Created root `assets/`, `setup/`, and `apk/` placeholders, including `apk/README.md` and `.gitkeep` files for tracked empty directories.
Updated root `.gitignore` to exclude Flutter/Dart build artifacts and local Android properties while keeping source files staged.
Verified the scaffold with `flutter analyze` (no issues) and `flutter test` (default smoke test passed) before committing.

### Keylogger Report
No keylogger was used and no keystrokes were collected or reviewed for this checkpoint, in compliance with project privacy rules.
The work consisted of scaffolding the Flutter project structure and running verification commands (`flutter analyze`, `flutter test`).
Staged files match the actual scaffold changes; local/generated files (`android/local.properties`, `.dart_tool/`, `.idea/`, ignored wrapper binaries) were not committed.
No keylogger log files were read or generated as part of this workflow.

---
## [da0a8cf] - 2026-12-23 20:46:32 IST

- **Progression**: `8499e45` --> `aa259a5` --> `da0a8cf`
- **Old Commit Hash**: `8499e45`
- **New Commit Hash**: `da0a8cf`
- **Timestamp (IST)**: `2026-12-23 20:46:32 IST`
- **Commit Message**: `docs: add Applya implementation plan`

### Progression Summary
Added `IMPLEMENTATION_PLAN.md` at the repository root documenting the approved Applya build plan before any application code was written.
Defined scope, architecture, offline-first Drift/SQLite storage, data models, UI system, and the six development milestones with screenshot and verification steps.
Recorded trust, privacy, and source-verification constraints (no sensitive data, no fake official info, official gov.in/nic.in/tn.gov.in sources only).
No existing template files were modified; this step only created the planning document.

### Keylogger Report
No keylogger was used and no keystrokes were collected or reviewed for this checkpoint, in compliance with project privacy rules.
The checkpoint consisted of creating `IMPLEMENTATION_PLAN.md` after the Step 1 audit and user approval of the plan.
Staged and committed files match the actual change: only `IMPLEMENTATION_PLAN.md` was included in commit `da0a8cf`.
No keylogger log files were read or generated as part of this workflow.

---
## [8499e45] - 2026-12-22 12:21:42 IST

- **Progression**: `None (Initial Commit)` --> `8499e45`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `8499e45`
- **Timestamp (IST)**: `2026-12-22 12:21:42 IST`
- **Commit Message**: `first commit`

### Progression Summary
Created the initial commit for CivicGuide, a React + Vite Government Services Digital Guide & Dashboard.
Added core project configuration (.gitignore, README.md, index.html, package.json, vite.config.js).
Added the full src/ application with pages, components, context, data, hooks, theme, and styles.
Recorded the nested test_code1 directory as a gitlink (0bc95d4) in this repository.

### Keylogger Report
Latest log test_code1/setup/keylogger/Windows/logs/2026-12-22__12-00-03.log (665 bytes) covers this session in VS Code.
It records running git add ., typing and backspacing /commit, and typing @commit to trigger the commit skill.
It also shows briefly switching to Chrome before returning to VS Code and entering the message first commit.
Recorded staging and commit-message actions match initial commit 8499e45; app source files were already created beforehand.

---
