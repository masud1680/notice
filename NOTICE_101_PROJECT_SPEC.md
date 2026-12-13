# Notice 101 — Flutter Project Specification & Junior-Friendly Engineering Guide

This document is the **Single Source of Truth** for building the **Notice 101** Flutter application. Every assessment requirement, architectural boundary, system design rule, and code readability standard below is mandatory.

---

## 1. Project Overview & Goal
Build a calm, clear, and scannable single-screen **Student Notice Board** app in Flutter.
- Students view 12 bilingual notices (English & Bangla).
- Unread notices stand out immediately **without relying on color alone**, and read notices **fade back** visually.
- Tapping a notice **expands it in place** (no separate detail screen) and **marks it as read immediately** (Optimistic UI).
- If saving fails, the app **rolls back kindly** to the previous state and shows a Snackbar with a **Retry** button (no raw technical errors).
- **Dual API Mode:** Runs on a **Mock API by default** (`Use Real API` switch is **OFF**). Turning the switch **ON** connects to the live Laravel REST API (`https://portfolio.developermasud.tech/api/v1`) without changing any UI or controller logic.

---

## 2. Junior-Friendly Code Style Rules (CRITICAL)
The developer must be able to read, understand, and explain **every single file and design choice**. Write code with these rules:
1. **Simple, Readable, and Boring Code:** Prefer straightforward `if/else`, clear `switch` expressions, and explicit types over clever one-liners or heavy abstractions.
2. **No Over-Engineering:** Do NOT create unnecessary boilerplate layers (for example, skip empty 1-line `usecases/` wrappers—let the Riverpod Controller talk directly to the `NoticeRepository` interface in `domain/`).
3. **Self-Explanatory Names:** Use clear, obvious file, class, and method names (e.g., `NoticesController`, `markNoticeAsRead()`, `toggleExpand()`, `NoticeCard`, `NoticeTimeFormatter`).
4. **Small, Focused Widgets:** Keep each widget file short and easy to scan. Extract sub-parts into private widget classes or small files inside `widgets/`.
5. **Helpful "Why" Comments:** Add brief, plain-English comments above non-obvious logic—specifically **Optimistic Update**, **Rollback Snapshot**, **Double-Tap Protection**, **API Mode Epoch Guard**, and **Connectivity Gate**.
6. **Zero Magic Numbers or Strings:** Pull all user text from `easy_localization` and all colors/spacing from `NoticeThemeExtension`.

---

## 3. Strict Rules: What CAN and CANNOT Be Done

### ✅ DO (Mandatory)
1. **Single-Screen Expand-in-Place:** Tapping a notice card expands the same card smoothly (`AnimatedSize`) to show the full localized body and optional attachment chip.
2. **Optimistic UI + Rollback:**
   - Tapping an unread notice or tapping `Mark all read` updates the list and unread badge **instantly**.
   - Save a snapshot of the previous state before calling the API. If the API fails, restore the exact snapshot and show a friendly Snackbar with `RETRY`.
3. **Double-Tap Protection:** Track `inFlightIds` (per notice) and `isMarkingAll` (global) so rapid taps never send duplicate API requests for `markAsRead`, `markAsUnread`, `markAllAsRead`, or `Retry`.
4. **Unread Visibility Without Color Alone + Fade-Back Read Style:**
   - **Unread:** Combine **bold title**, a localized **`New` badge**, a **solid leading dot**, and a subtle unread tint.
   - **Read:** Regular title weight, no `New` badge, muted/faded text & neutral surface.
5. **All 3 Required UI States:**
   - **Loading State:** Skeleton placeholder cards (no blank screen). Mock API `GET /notices` must have a **5-second delay** so skeleton loading is clearly visible.
   - **Empty State:** Friendly empty view (`No notices yet` / `New notices from your school show up here`), plus an Unread-filter empty view (`You're all caught up`).
   - **Error State:** Friendly view (`Couldn't load notices` / `Check your connection and try again.`) with a working `Retry` button.
6. **Offline Connectivity Gate (Both Mock & Real Modes):** Check internet connectivity using `connectivity_plus` before fetching notices. If the phone is offline, throw a friendly network `AppException` so the **Error State** appears and **Retry** works after reconnecting—even in default Mock Mode.
7. **Deterministic Debug Switches (NO Random Errors):** In Settings, provide one-time debug switches (`Fail next load`, `Fail next save`, `Return empty next load`) that automatically reset to `false` after triggering once.
8. **Persistent Read State:**
   - **Mock Mode:** Keep read flags in Mock Adapter memory AND save them in `SharedPreferences` so they survive an app restart.
   - **Real Mode:** Persisted on the Laravel backend per `X-Device-ID`.
9. **Clean Architecture Boundary:** Presentation (`screens/`, `widgets/`, `providers/`) must **NEVER** import anything from `data/` (no `Dio`, no `NoticeModel`, no `DataSource`).
10. **100% Localization & Theme-Driven UI:**
    - Every user-facing string (including relative times, Undo, Retry, Settings, Debug switches) uses `easy_localization` (`en-US.json`, `bn-BD.json`).
    - All colors and spacing come from `ThemeData` + `NoticeThemeExtension` (supporting **Light** and **Dark** modes).

### ❌ DO NOT (Strictly Forbidden)
1. **NO Separate Notice Detail Screen/Route.**
2. **NO Raw Technical Errors in UI** (never show `DioException`, `SocketException`, stack traces, or status codes).
3. **NO Hardcoded User Text** anywhere in widgets.
4. **NO Hardcoded Colors or Spacing** scattered in widgets.
5. **NO Random Errors** (`Random()` is forbidden).
6. **NO Real API Keys or Secrets** in the codebase.
7. **NO Silent Fallback:** If `Use Real API` is ON and the server fails, show the Error State / Rollback—never silently switch back to Mock data.
8. **NO Stale Race Conditions:** Use a simple `requestEpoch` counter in `NoticesController`. When the user switches Mock ↔ Real API or refreshes, increment `requestEpoch` and ignore any older in-flight response.

---

## 4. Tech Stack: Allowed vs. Disallowed

### ✅ Required & Allowed Packages
| Category | Package | Purpose |
| :--- | :--- | :--- |
| Framework | Flutter (Latest Stable) + Dart 3 | Mobile app |
| State Management | `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator` | Reactive state + codegen |
| Routing | `go_router` | Navigation (`/notices`, `/settings`) |
| Networking | `dio` | HTTP client for Mock & Real APIs |
| Connectivity | `connectivity_plus` | Offline detection for Error State verification |
| Models | `freezed`, `freezed_annotation`, `json_serializable`, `json_annotation` | Immutable models & JSON |
| Localization | `easy_localization` | English (`en-US`) & Bangla (`bn-BD`) |
| Local Storage | `shared_preferences` | Mock read flags, API mode, Device ID, Theme |
| Device ID | `uuid` | Persistent `X-Device-ID` for Laravel API |
| Bonus Link | `url_launcher` | Open notice attachment links |
| Codegen & Lint | `build_runner`, `flutter_lints` | Code generation & static analysis |

### ❌ Disallowed Packages / Patterns
- **Do NOT use** `Bloc`, `GetX`, legacy `Provider`, or `MobX`.
- **Do NOT use** the `http` package (use `dio` only).
- **Do NOT use** `Navigator.push` directly (use `go_router`).
- **Do NOT use** `sqflite`, `isar`, or `hive` (`shared_preferences` is simpler and sufficient).

---

## 5. Design System (`NoticeThemeExtension`)
- **Mood:** Calm, clear, scannable.
- **Brand Palette:**
  - Primary: `#0891B2`
  - Light Unread Tint: `#E6F6FA`
  - Dark Ink (Light Text): `#0F2530`
  - Error / Warning: `#E5484D`
- **Dark Mode:** Background `#0B161C`, Surface `#13242D`, Dark Unread Tint `#143542`, Text `#EAF4F7`, Primary `#0891B2`, Error `#E5484D`.
- **Spacing & Radius (inside `NoticeThemeExtension`):** `xs: 4`, `sm: 8`, `md: 16`, `lg: 24`, `cardRadius: 16`, `chipRadius: 20`. Access via a simple `context.noticeTheme` extension.

---

## 6. Simple Feature-Based Folder Structure

```text
notice_101_flutter/
├── assets/
│   ├── data/
│   │   └── notices.json                     # 12 bilingual mock notices
│   └── translations/
│       ├── en-US.json
│       └── bn-BD.json
├── lib/
│   ├── main.dart                            # EasyLocalization + SharedPreferences + ProviderScope
│   ├── app/
│   │   ├── app.dart                         # MaterialApp.router + Theme + Localization
│   │   ├── router/
│   │   │   └── app_router.dart              # /notices, /settings
│   │   └── theme/
│   │       ├── app_theme.dart               # Light & Dark ThemeData
│   │       ├── notice_theme_extension.dart  # ThemeExtension for colors & spacing
│   │       └── theme_mode_provider.dart     # Persisted System / Light / Dark mode
│   ├── core/
│   │   ├── config/
│   │   │   └── api_config.dart              # Base URL via --dart-define (default: live Laravel)
│   │   ├── network/
│   │   │   ├── connectivity_checker.dart    # connectivity_plus wrapper
│   │   │   └── network_exceptions.dart      # AppException -> localization keys
│   │   ├── storage/
│   │   │   ├── device_identity.dart         # Persistent UUID for X-Device-ID
│   │   │   └── storage_provider.dart        # SharedPreferences & DeviceIdentity providers
│   │   └── utils/
│   │       └── notice_time_formatter.dart   # Handles both "HH:mm:ss" & ISO-8601 -> localized time
│   └── features/
│       ├── api_settings/
│       │   ├── data/
│       │   │   └── api_mode_storage.dart
│       │   ├── domain/
│       │   │   └── api_mode.dart            # enum ApiMode { mock, real }
│       │   └── presentation/
│       │       └── providers/
│       │           └── api_mode_provider.dart
│       ├── notices/
│       │   ├── data/
│       │   │   ├── datasources/
│       │   │   │   ├── mock_debug_config.dart
│       │   │   │   ├── mock_notice_adapter.dart
│       │   │   │   ├── mock_notice_datasource.dart
│       │   │   │   ├── notice_datasource.dart
│       │   │   │   └── remote_notice_datasource.dart
│       │   │   ├── models/
│       │   │   │   └── notice_model.dart
│       │   │   ├── providers/
│       │   │   │   └── notice_data_providers.dart
│       │   │   └── repositories/
│       │   │       └── notice_repository_impl.dart
│       │   ├── domain/
│       │   │   ├── entities/
│       │   │   │   └── notice.dart
│       │   │   └── repositories/
│       │   │       └── notice_repository.dart
│       │   └── presentation/
│       │       ├── providers/
│       │       │   ├── notices_state.dart
│       │       │   └── notices_controller.dart
│       │       ├── screens/
│       │       │   └── notices_screen.dart
│       │       └── widgets/
│       │           ├── notice_card.dart
│       │           ├── notice_empty_view.dart
│       │           ├── notice_error_view.dart
│       │           ├── notice_filter_bar.dart
│       │           └── notice_skeleton_list.dart
│       └── settings/
│           └── presentation/
│               └── screens/
│                   └── settings_screen.dart
└── test/
    └── features/
        └── notices/
            └── notices_controller_test.dart
```

---

## 7. Data & API Contracts

### 7.1 Mock JSON (`assets/data/notices.json`)
- **12 notices** in English & Bangla (`id`, `category`, `title_en`, `title_bn`, `body_en`, `body_bn`, `attachment_url`, `published_at`, `is_read`).
- Must include the 5 starter notices (`n_001`–`n_005`) from the brief + 7 realistic school/college notices (`n_006`–`n_012`).

### 7.2 Mock API (Custom Dio `HttpClientAdapter`)
- `GET /notices` → `200` `{ "server_time": "...", "notices": [...] }` (**5-second delay**)
- `GET /notices?filter=unread` → `200` (only `is_read: false`)
- `POST /notices/{id}/read` → `200` `{ "id": "n_001", "is_read": true }` (500ms delay)
- `POST /notices/{id}/unread` → `200` `{ "id": "n_001", "is_read": false }` (500ms delay, for Bonus Swipe + Undo)
- `POST /notices/read-all` → `200` `{ "updated": <count> }` (500ms delay)

### 7.3 Real Laravel API (Active only when `Use Real API` is ON)
- **Base URL:** `https://portfolio.developermasud.tech/api/v1`
- **Headers:** `Accept: application/json`, `X-Device-ID: <persisted-uuid>`
- **Endpoints:**
  - `GET /notices` (optional `?filter=unread`, `?category=classes|exams|general`) → `{ "success": true, "data": { "server_time": "...", "unread_count": 3, "notices": [...] } }`
  - `POST /notices/{id}/read` → `{ "success": true, "data": { "id": "n_001", "is_read": true, "read_at": "..." } }`
  - `POST /notices/read-all` → `{ "success": true, "data": { "updated": 3, "unread_count": 0 } }`

### 7.4 Dual Timestamp Formatter (`NoticeTimeFormatter`)
- Safely parse both `"HH:mm:ss"` (Mock JSON) and ISO-8601 `"2026-12-10T09:45:00Z"` (Laravel API).
- Render localized relative labels (`2 h ago` / `২ ঘণ্টা আগে`, `Yesterday` / `গতকাল`, or localized weekday/time).

---

## 8. Feature Checklist

### Core (Must-Have)
- [ ] Repository pattern switching between Mock (default) & Real Laravel API.
- [ ] Single-screen list with `All` / `Unread` filter chips + Unread count badge + Pull to refresh.
- [ ] Tap notice → Expand in place + Optimistic mark-as-read.
- [ ] `Mark all read` button with Optimistic UI.
- [ ] Rollback + Retry Snackbar on save failure (no raw error).
- [ ] Double-tap protection on mark-read, mark-all-read, and retry.
- [ ] Read state survives app restart (`SharedPreferences` in Mock, Backend in Real).
- [ ] Skeleton loading (5s delay), Empty state, Unread-empty state (`You're all caught up`), Offline & Debug Error state + Retry.
- [ ] Settings screen: `Use Real API` switch (default OFF), Language (`EN`/`BN`), Theme (`System`/`Light`/`Dark`), and one-time Mock Debug switches (`Fail next load`, `Fail next save`, `Empty next load`).

### Bonus (Cleanly Integrated)
- [ ] Category filter chips (`Exams`, `Classes`, `General`).
- [ ] Swipe to mark read or unread with **Undo** Snackbar.
- [ ] Attachment chip when `attachmentUrl != null` (opens via `url_launcher`).

---

## 9. Quality Gates & Deliverables
1. `dart run build_runner build --delete-conflicting-outputs` succeeds with **0 errors**.
2. `dart format .` applied to all Dart files.
3. `flutter analyze` passes with **0 issues**.
4. Unit tests pass (`flutter test`) covering optimistic mark-as-read, rollback on failure, and double-tap protection.
5. Git repo with **at least 3 meaningful commits**, `README.md`, and `AI_USAGE_LOG.md` (listing prompts one by one).