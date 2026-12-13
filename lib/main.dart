import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/storage/storage_provider.dart';
import 'features/api_settings/data/api_mode_storage.dart';
import 'features/api_settings/domain/api_mode.dart';
import 'features/notices/data/datasources/mock_debug_config.dart';
import 'features/notices/data/providers/notice_data_providers.dart';
import 'features/notices/domain/entities/mock_debug_state.dart';
import 'features/notices/domain/repositories/notice_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  final preferences = await SharedPreferences.getInstance();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en', 'US'), Locale('bn', 'BD')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en', 'US'),
      child: ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(preferences),
          apiModeStorageProvider.overrideWith(
            (ref) =>
                SharedPrefsApiModeStorage(ref.watch(sharedPreferencesProvider)),
          ),
          mockDebugStateProvider.overrideWith(MockDebugNotifier.new),
          noticeRepositoryProvider.overrideWith(
            (ref) => ref.watch(noticeRepositoryImplProvider),
          ),
        ],
        child: const NoticeApp(),
      ),
    ),
  );
}
