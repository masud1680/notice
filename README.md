# Notice 101 — Student Notice Board

A calm, clear, and scannable bilingual (**English & বাংলা**) Student Notice Board app built with Flutter, Riverpod, GoRouter, Dio, Freezed, and EasyLocalization.

---

## Key Features

- **Single-Screen Expand-in-Place:** Tapping any notice card smoothly expands it (`AnimatedSize`) to display the full localized message and optional attachment chip (`url_launcher`), without navigating to a separate detail screen.
- **Unread Visibility Without Color Alone + Read Fade-Back:**
  - **Unread:** Solid leading dot, localized `New` badge, bold title, and subtle unread tint (`#E6F6FA` light / `#143542` dark).
  - **Read:** Regular font weight, no `New` badge, muted text, and neutral surface.
- **Optimistic UI & Safe Rollback:**
  - Expanding an unread notice, tapping **Mark all read**, or swiping a card updates the list and unread badge immediately.
  - A state snapshot is saved before the API call; if saving fails, the exact snapshot is restored with a friendly **Retry** Snackbar.
- **Double-Tap Protection & Epoch Guard:**
  - `inFlightIds` and `isMarkingAll` prevent duplicate API requests on rapid taps.
  - `requestEpoch` discards stale responses when switching between Mock and Real APIs.
- **Dual API Mode:**
  - **Mock API (Default):** Backed by `assets/data/notices.json` through a custom Dio `HttpClientAdapter` (`MockNoticeDioAdapter`) with a 5-second load delay for skeleton visibility and persistent read flags in `SharedPreferences`.
  - **Real Laravel API:** Toggle **Use Real API** in Settings to connect to `https://portfolio.developermasud.tech/api/v1` with a persisted `X-Device-ID` UUID.
- **Offline Connectivity Gate:** Checks `connectivity_plus` before requests in **both** Mock and Real modes so offline states and **Retry** flows work consistently.
- **Bonus Features:** Category filter chips (`Classes`, `Exams`, `General`), swipe left/right to toggle read/unread with **Undo** Snackbar, and attachment link chip.

---

## Setup & Commands

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter run
```

Optionally override the backend base URL at build/run time:

```bash
flutter run --dart-define=API_BASE_URL=https://portfolio.developermasud.tech/api/v1
```

---

## Verification Guide

1. **Skeleton Loading (5s):** Launch the app in default Mock Mode — animated skeleton placeholder cards appear for 5 seconds before the 12 bilingual notices render.
2. **Expand-in-Place & Persistent Read State:** Tap an unread notice to expand it and watch the unread badge drop immediately. Restart the app — read state persists via `SharedPreferences`.
3. **Empty State:**
   - Read or mark all notices as read, then tap the **Unread** filter chip to see `"You're all caught up"`.
   - Or open **Settings → Mock API Debug Tools → Return empty next load**, return to Notices, and pull to refresh to verify the global empty view (`"No notices yet"`).
4. **Offline & Error State:**
   - Turn off Wi-Fi/Mobile Data (even in Mock Mode) and pull to refresh to trigger the offline Error State, then reconnect and tap **Retry**.
   - Or toggle **Settings → Mock API Debug Tools → Fail next load** and pull to refresh.
5. **Rollback & Retry Snackbar:** Toggle **Settings → Mock API Debug Tools → Fail next save**, then tap an unread notice or **Mark all read**. The UI updates optimistically, rolls back to the exact previous snapshot after 500ms, and displays a friendly **Retry** Snackbar.
6. **Real API Mode:** Open **Settings → Use Real API** and toggle it **ON**. The app switches to the live Laravel server (`Live API` badge) using the persistent `X-Device-ID` shown under Device Info.
