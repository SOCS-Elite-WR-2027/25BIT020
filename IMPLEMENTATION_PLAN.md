# Applya — Implementation Plan

**App name:** Applya
**Tagline:** Your Government Services, Simplified.
**Package ID:** `com.applya.app` (Android applicationId `com.applya.app`, organization `com.applya`)
**Primary language:** English (architecture prepared for Tamil)
**Platforms:** Android and Web
**Working folder for Flutter source:** `Source-Code/`
**Repository strategy:** Build inside the existing root repository. Existing root files (`src/`, `index.html`, `package.json`, `vite.config.js`, `README.md`, `CHANGELOG.md`, `.gitignore`, `test_code1/`) are left untouched and are **not** used as verified government information.

---

## 1. Project overview

Applya is an independent, offline-first government-services **guidance and application-organizing** mobile application for Indian citizens, with initial emphasis on Tamil Nadu services. It helps users:

- Discover government schemes and services.
- Understand published eligibility criteria and required documents.
- Follow step-by-step application instructions and open official government portals.
- Save favourite services and track recently viewed services.
- Maintain private, manually managed application records and document checklists.
- Track progress with statuses and in-app reminder dates.

**Non-negotiable trust and privacy principles:**

1. Applya is **not** an official government application and is not affiliated with or endorsed by any government authority.
2. Applya does **not** submit applications, fetch live government application status, or replace official portals.
3. Government reference content is sourced from official domains (`gov.in`, `nic.in`, `tn.gov.in`). Anything not verified is explicitly labelled **"Needs verification"**; demonstration content is explicitly labelled **"Demonstration data"**.
4. No Aadhaar numbers, OTPs, passwords, bank details, or other sensitive personal information are collected or stored. Reference/application numbers are optional free-text user notes only.
5. All user-generated records stay on the device. No login, no analytics, no network calls to third-party services.

**Disclaimer shown in the app and on the About/Privacy screens:**

> "Applya is an independent government-services information and application-organizing platform. It is not affiliated with or endorsed by any government authority. Users should verify information and complete applications through official government portals."

---

## 2. Main application features

| Feature | Description |
|---|---|
| Splash & onboarding | Branded launch screen, 3 concise introductory slides explaining guidance vs. official submission, privacy, and offline use; skippable, shown once (persisted preference). |
| Dashboard | Personalized greeting, search entry, popular services, category tiles, recently viewed, favourites, quick-access cards (checklist, tracker, disclaimer). |
| Services directory | Searchable/filterable/sortable catalogue of curated services with department, state/central scope, verification status, and official source link. |
| Service details | Overview, who can apply, eligibility criteria (age/income where officially published), required documents, step-by-step procedure, processing info only if verified, official website, important notes, last verified date. |
| Eligibility guidance | Short question flow per service; computes a **preliminary** indication of whether the user appears to meet published criteria, with an explicit "does not guarantee approval" notice. |
| Document checklist | Per-service document list with collected/pending states, personal notes, progress indicator, and reset action. Stored locally per service. |
| Application organizer | Create/edit/delete personal application records: service, optional reference number, submission date, status, reminder date, notes. Manual status updates only. |
| Application tracker | Summary counts (total, pending, approved, rejected), search/status filter, history, edit/delete, reminder dates, progress timeline. |
| Favourites & recently viewed | Persistent saved services and recently opened services. |
| Profile & settings | Display name, preferred language (English now, Tamil prepared), saved services/records counts, theme (system/light/dark), notification/reminder preferences, privacy settings, About, Privacy Policy, disclaimer. |
| Offline-first | Bundled read-only reference catalogue + local SQLite database; full functionality without internet. Official links open via `url_launcher` when online and show a clear error if unavailable. |

---

## 3. Screen descriptions

1. **Splash** — Applya logo, tagline, subtle branding animation, initializes local database and preferences.
2. **Onboarding (3 pages)** — "Discover services", "Prepare your documents", "Stay organized — privately"; Skip / Next / Get Started.
3. **Dashboard (`/`)** — Greeting + branding header, prominent search bar, "Popular services" horizontal cards, "Browse by category" grid, "Recently viewed", "Your favourites", quick-access cards (Document checklist, Application tracker, Official-source notice).
4. **Services directory (`/services`)** — Search field, category chips, state/central filter, sort (name / recently verified / popularity), service cards with verification badge, favourites toggle, empty/no-results states.
5. **Service details (`/services/:id`)** — Segmented/sectioned layout: Overview, Who can apply, Eligibility (age/income), Required documents, Application procedure, Processing info, Official website button (`url_launcher`), Important notes, source + "Last verified" footer, actions: Check eligibility, Document checklist, Add to tracker, Favourite.
6. **Eligibility guidance (`/services/:id/eligibility`)** — Step-by-step questions derived from structured published criteria; result screen with met/unmet/unknown breakdown and prominent preliminary-only disclaimer.
7. **Document checklist (`/services/:id/checklist`)** — Progress ring/bar, collected/pending toggles, personal note field per document, reset confirmation, "what to do next" guidance.
8. **Application organizer form (`/tracker/new`, `/tracker/:id/edit`)** — Service selector, optional reference number, submission date, status dropdown, reminder date, notes, validation.
9. **Application tracker (`/tracker`)** — Four summary stat cards, search + status filter chips, application cards with timeline and quick status update, edit/delete with confirmation, reminder indicators.
10. **Favourites (`/favourites`)** — Saved services list with quick navigation and remove action; empty state.
11. **Profile (`/profile`)** — Display name editor, language selector (English active, Tamil "coming soon"), theme selector, reminder/notification toggles, privacy summary, data management (clear local data with confirmation), About Applya, Privacy Policy, Disclaimer.
12. **Settings / About / Privacy** — Reachable from Profile with full disclaimer, source policy, and privacy statement.

---

## 4. Bottom navigation structure

Five primary destinations, implemented with `NavigationBar` (Material 3):

| Index | Destination | Route | Icon |
|---|---|---|---|
| 0 | Home | `/` | `Icons.home_outlined` / `Icons.home` |
| 1 | Services | `/services` | `Icons.account_balance_outlined` |
| 2 | Tracker | `/tracker` | `Icons.track_changes_outlined` |
| 3 | Favourites | `/favourites` | `Icons.favorite_outline` |
| 4 | Profile | `/profile` | `Icons.person_outline` |

All secondary screens (details, eligibility, checklist, forms, settings, about, privacy) are pushed above this shell with a back button and keep navigation state intact. On wide screens (web/tablet, >= 840 dp), the shell constrains content to a readable max width and uses a `NavigationRail` alongside the same routes.

---

## 5. Data models

**Read-only reference content** (`lib/data/models/`, sourced from `assets/data/services.json`):

- `ServiceCategory` — `id`, `name`, `iconName`, `description`, `sortOrder`.
- `GovernmentService` — `id`, `name`, `department`, `jurisdiction` (`central` | `stateTamilNadu` | `stateOther`), `categoryId`, `shortDescription`, `overview`, `whoCanApply`, `eligibility` (`List<EligibilityCriterion>`), `ageCriteria`, `incomeCriteria`, `documents` (`List<DocumentRequirement>`), `applicationSteps` (`List<ApplicationStep>`), `processingInformation`, `officialUrl`, `officialDomain`, `importantNotes`, `lastVerified`, `verificationStatus` (`verified` | `needsVerification` | `demonstration`), `sourceUrls`, `isPopular`, `isDemonstration`.
- `EligibilityCriterion` — `id`, `label`, `question`, `criterionType`, `expectedAnswer`, `helpText`, `isVerified`.
- `DocumentRequirement` — `id`, `name`, `description`, `isOptional`, `isVerified`.
- `ApplicationStep` — `order`, `title`, `description`, `officialOnly` flag.

**User-generated local records** (SQLite/Drift tables):

- `ApplicationRecord` — `id`, `serviceId`, `serviceNameSnapshot`, `referenceNumber` (optional), `submissionDate`, `status`, `reminderDate`, `notes`, `createdAt`, `updatedAt`, `statusHistory` (timeline entries).
- `ChecklistState` / `ChecklistItemState` — `serviceId`, `documentId`, `isCollected`, `note`, `updatedAt`.
- `FavouriteService` — `serviceId`, `createdAt`.
- `RecentlyViewedService` — `serviceId`, `viewedAt` (capped at 20 entries).
- `UserPreferences` — `displayName`, `themeMode`, `languageCode`, `onboardingCompleted`, `remindersEnabled`, `privacyAcknowledged`.
- `ApplicationStatus` enum — `planning`, `documentsPending`, `readyToApply`, `submitted`, `underReview`, `approved`, `rejected`.

Separation rule: bundled JSON reference content is **immutable and read-only**; user records live exclusively in the local database. No user record is ever overwritten by catalogue updates (service names are snapshotted on record creation).

---

## 6. Offline-first storage architecture

**Chosen stack:** Drift (`drift` + `drift_flutter`) backed by SQLite on Android and bundled sqlite3 WASM on Web, plus `shared_preferences` only for instant theme boot preference. Rationale: real relational database with typed queries, first-class schema migrations, one code path for Android and Web, and no cloud dependency.

- **Reference layer:** `assets/data/services.json` + `assets/data/categories.json` loaded once through `ReferenceDataRepository` into immutable in-memory models. Available offline at all times.
- **Local database layer:** `AppDatabase` (Drift) in `lib/data/local/` with DAOs for applications, checklists, favourites, recently viewed, and preferences. Lazy singleton initialized at splash; injectable in-memory database for tests.
- **Domain/repository layer:** `ServiceRepository` (search/filter/sort/details), `UserStorageRepository` (all private data operations), `EligibilityEvaluator` (pure logic, unit-tested). State exposed through lightweight `ChangeNotifier` controllers + `InheritedNotifier` (no heavy state-management dependency).
- **Migration planning:** explicit `SchemaVersion` (starts at v1) with `onUpgrade` calling ordered versioned migration callbacks. Rules: additive-only changes, nullable columns/defaults, never `DROP TABLE` of user data, preserve all user rows across versions, and validation test for opening v1 → vN. Backup/export can be added later without schema breakage.
- **Network handling:** no required network calls. `url_launcher` opens official portals with `canLaunchUrl`/`LaunchMode.externalApplication`; failures show a clear message that internet is required for official portals. Reference content never silently "refreshes" from unverified sources.

---

## 7. UI design system

- **Material 3** (`useMaterial3: true`), `ColorScheme.fromSeed(seedColor: #1454A8)` — professional government-trust blue and clean white surfaces, with teal/green accents for progress and amber for "Needs verification".
- **Typography:** Google Fonts not required (avoid extra dependency + offline font fetch); use platform-safe clean typography with `TextTheme` scale tuned for readability (minimum 12 sp captions, 16 sp body, 20–28 sp headings).
- **Spacing & shape tokens:** 4/8/12/16/24/32 dp spacing scale; 12/16/24 dp card radii; 44 dp minimum touch targets (accessibility).
- **Reusable widgets:** `AppCard`, `SectionHeader`, `StatusBadge`, `VerificationBadge`, `SearchField`, `EmptyState`, `LoadingState`, `ErrorBanner`, `DisclaimerBanner`, `ProgressSummary`, `ServiceCard`, `PrimaryButton`, `ResponsiveScaffold`.
- **Motion:** subtle 200–300 ms fade/slide transitions respecting `MediaQuery.disableAnimations`.
- **Accessibility:** semantic labels, tooltips, sufficient contrast in both themes, keyboard-friendly web focus, no colour-only status encoding.

---

## 8. Light and dark themes

| Token | Light | Dark |
|---|---|---|
| Primary | Deep trust blue `#1454A8` | Light azure `#8AB8F5` |
| Surface | `#FFFFFF` / `#F4F7FB` | `#121821` / `#1A2230` |
| On-surface | `#16202E` | `#E8EEF7` |
| Outline | `#D7E1EE` | `#334155` |
| Success / Warning / Error | Material 3 semantic tones | Material 3 semantic tones |

Theme preference: System / Light / Dark, persisted in `UserPreferences` and applied at startup from `shared_preferences` to avoid flash.

---

## 9. Folder-by-folder Flutter structure

```
IMPLEMENTATION_PLAN.md
assets/
  data/
    categories.json
    services.json
  images/
  icons/
  screenshots/
    01-dashboard.png ... 06-profile.png
setup/
apk/
  README.md
Source-Code/
  pubspec.yaml
  analysis_options.yaml
  lib/
    main.dart
    app.dart
    l10n/
      app_en.arb
      app_ta.arb            (Tamil prepared; not enabled until translated)
    core/
      constants/app_strings.dart, app_sizes.dart, app_theme.dart, app_icons.dart
      theme/app_theme.dart, color_tokens.dart, text_theme.dart
      routing/app_router.dart, route_paths.dart
      utils/date_utils.dart, validators.dart, url_helper.dart, result.dart
      widgets/app_card.dart, empty_state.dart, disclaimer_banner.dart, ...
    data/
      models/government_service.dart, service_category.dart, application_record.dart,
             checklist_state.dart, user_preferences.dart, enums.dart
      local/app_database.dart, app_database.g.dart, daos/, migrations/
      repositories/reference_data_repository.dart, user_storage_repository.dart
      sources/services_asset_source.dart
    features/
      splash/splash_screen.dart
      onboarding/onboarding_screen.dart, onboarding_slide.dart
      dashboard/dashboard_screen.dart, dashboard_controller.dart, widgets/
      services/services_screen.dart, services_controller.dart, widgets/service_card.dart
      categories/categories_screen.dart, category_tile.dart
      service_details/service_details_screen.dart, widgets/details_section.dart
      eligibility/eligibility_screen.dart, eligibility_controller.dart, eligibility_evaluator.dart
      documents/document_checklist_screen.dart, document_checklist_controller.dart
      favourites/favourites_screen.dart
      application_tracker/tracker_screen.dart, tracker_controller.dart,
                          application_form_screen.dart, widgets/status_timeline.dart
      notifications/reminder_helper.dart
      profile/profile_screen.dart, settings_screen.dart, about_screen.dart,
               privacy_policy_screen.dart, profile_controller.dart
    shared/
      widgets/app_shell.dart, responsive_layout.dart, service_list_item.dart
  test/
    unit/ (models, eligibility_evaluator, search/filter, validators, migrations)
    widget/ (dashboard, services, details, checklist, tracker, profile, theme)
    helpers/ (test_db.dart, fixtures.dart)
```

---

## 10. Testing strategy

- **Unit tests:** model JSON parsing, search/category/sort logic, eligibility evaluator (all outcomes), status transitions and counts, date/input validators, database CRUD + persistence + migrations using an in-memory Drift database.
- **Widget tests:** key screens render expected content, favourites toggle, search/filter interaction, checklist toggles and progress, application add/edit/delete, empty states, theme switching, disclaimer visibility.
- **Integration/smoke test:** app startup, onboarding skip/complete, bottom navigation across all five tabs, deep navigation into service details → eligibility → checklist → tracker.
- **Verification commands per milestone:** `flutter analyze`, `flutter test`.
- **Release verification:** `flutter build apk --release`, `flutter build appbundle --release` (will require Android SDK cmdline-tools + accepted licenses; will report actual output).

---

## 11. Six development milestones

| Milestone | Scope | Verification | Screenshot |
|---|---|---|---|
| **M1 – UI Foundation & Dashboard** | Flutter project init, clean architecture folders, theme system (light/dark), splash, onboarding, dashboard, bottom nav, responsive shell | `flutter analyze`, `flutter test` | `assets/screenshots/01-dashboard.png` |
| **M2 – Services Directory** | Curated verified/needs-verification catalogue JSON, 10 categories, search, filters, sorting, favourites, recently viewed | `flutter analyze`, `flutter test` | `assets/screenshots/02-services.png` |
| **M3 – Service Details & Eligibility** | Full details sections, official link launcher, structured eligibility questionnaire + preliminary guidance, step-by-step application guide | `flutter analyze`, `flutter test` | `assets/screenshots/03-service-details.png` |
| **M4 – Document Checklist & Application Organizer** | Per-service checklist with notes/progress/reset, application create/edit form with validation, manual statuses | `flutter analyze`, `flutter test` | `assets/screenshots/04-document-checklist.png` |
| **M5 – Tracker & Profile** | Tracker stats, search/filter, timeline, reminders, edit/delete, profile with preferences, privacy, About | `flutter analyze`, `flutter test` | `assets/screenshots/05-application-tracker.png` |
| **M6 – Polish, Settings & Release Prep** | Dark mode polish, empty/loading/error states, accessibility, app icon/splash branding, settings, privacy policy, disclaimer, final navigation test | `flutter analyze`, `flutter test` | `assets/screenshots/06-profile.png` |

**Step 5 (local database & offline)** is implemented incrementally across M1–M5 (DB foundation in M1/M4, full offline verification in M6).
**Step 6 (testing & release)** executes after M6 approval.

Each milestone is paused for your review and explicit approval before the next one begins. Git checkpoints follow your standing rules: list changed files, explain changes, suggest a commit message, ask "Commit these files?", and wait for approval.

---

## 12. Screenshot plan

Genuine screenshots of the running app only, saved to `assets/screenshots/` with exact sequential names:

- `01-dashboard.png` (M1)
- `02-services.png` (M2)
- `03-service-details.png` (M3)
- `04-document-checklist.png` (M4)
- `05-application-tracker.png` (M5)
- `06-profile.png` (M6)

Capture approach: run the real Flutter app on an attached Android device/emulator (`adb screencap`) or on Chrome via `flutter run -d chrome` with a real browser screenshot of the running app. Current audit shows **no attached device/emulator** and `adb` not on PATH, so emulator/browser capture will be attempted when each milestone is reached; if capture is unavailable, I will explicitly report that no screenshot was captured rather than fabricating one. Screenshots are never reused across milestones.

---

## 13. Risks and open questions

1. **Official data verification:** Every service URL, eligibility rule, document list, and fee/deadline must be checked against official `gov.in`, `nic.in`, or `tn.gov.in` sources during M2/M3. Where verification cannot be completed, entries will be marked **"Needs verification"** or excluded. No invented fees, deadlines, or links.
2. **Android build prerequisites:** `flutter doctor` reports missing `cmdline-tools` and unknown Android license status. `flutter build apk`/`appbundle` may require installing cmdline-tools and running `flutter doctor --android-licenses` with your approval.
3. **Screenshot capture environment:** No attached device found; web/browser capture or starting an emulator may be needed.
4. **Commit workflow conflict:** The required `commit-progression-changelog-builder` agent exists only inside `test_code1/setup/` and depends on keylogger logs, which your standing rules prohibit creating or collecting. Before any approved commit, I will report this and ask whether to use an alternative two-commit workflow (main commit + separate changelog commit referencing the hash) with no keylogger report and no push without explicit approval.
5. **Origin remote:** Present (`https://github.com/SOCS-Elite-WR-2027/25BIT020.git`), confirmed in Step 1; will re-confirm before any push.
6. **Reminders:** Plan uses in-app reminder dates and due indicators (no OS notification permission or background service). Push notifications can be a future enhancement if desired.
7. **Tamil language:** Architecture (`intl` + ARB + locale switching) is prepared in M1; full Tamil translation is deferred until verified translations are provided.
8. **Existing template files:** Root React demo files will remain untouched; no deletion or overwrite without your permission.
