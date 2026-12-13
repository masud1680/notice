# AI Usage Log — Notice 101

This log records the prompts used during the development of **Notice 101** in chronological order.

## Prompt 1
- **Prompt:** `@ai_agent_starter_prompt.md` + `@notice_101_project_specification.md` (Provided project specification, junior-friendly code style rules, strict architectural boundaries, tech stack, folder structure, and API contracts.)
- **Outcome:**
  - Probed the live Laravel API (`https://portfolio.developermasud.tech/api/v1/notices`) to verify exact response shapes (`id`, `code`, `data` list, `read`/`read-all` endpoints).
  - Configured `pubspec.yaml`, Android permissions, bilingual localization (`en-US.json`, `bn-BD.json`), and 12 mock notices (`assets/data/notices.json`).
  - Built core utilities (`ApiConfig`, `ConnectivityChecker`, `DeviceIdentity`, `AppException`, `NoticeTimeFormatter`), `NoticeThemeExtension` + Light/Dark `AppTheme`, and `AppRouter`.
  - Built `ApiMode`, `Notice` Freezed entity, `NoticeModel`, `MockDebugNotifier`, `MockNoticeDioAdapter` (5s load delay + `SharedPreferences` read persistence), `MockNoticeDataSource`, `RemoteNoticeDataSource`, and `NoticeRepositoryImpl`.
  - Built `NoticesState`, `NoticesController` (Optimistic UI, Rollback Snapshot, Double-Tap Protection, Epoch Guard), `NoticesScreen`, expandable `NoticeCard`, `NoticeFilterBar`, `NoticeSkeletonList`, `NoticeEmptyView`, `NoticeErrorView`, and `SettingsScreen`.
  - Added unit tests in `test/features/notices/notices_controller_test.dart` and verified `dart format .`, `flutter analyze`, and `flutter test`.

## Prompt 2
- **Prompt:** `retry`
- **Outcome:** Resumed after the initial tool turn and completed code generation (upgraded `freezed` 4.0.3 / `riverpod_generator` 4.0.10 for Dart 3.14 compatibility), implemented the full presentation layer, switched to `package:material_ui/material_ui.dart` for zero analyzer warnings, added unit tests, `README.md`, `AI_USAGE_LOG.md`, and created Git commits.
