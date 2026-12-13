import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/notice_theme_extension.dart';
import '../../../../app/theme/theme_mode_provider.dart';
import '../../../../core/storage/storage_provider.dart';
import '../../../api_settings/domain/api_mode.dart';
import '../../../api_settings/presentation/providers/api_mode_provider.dart';
import '../../../notices/domain/entities/mock_debug_state.dart';
import '../../../notices/presentation/providers/notices_controller.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ext = context.noticeTheme;
    final apiMode = ref.watch(apiModeControllerProvider);
    final useRealApi = apiMode == ApiMode.real;
    final themeMode = ref.watch(appThemeModeProvider);
    final debugState = ref.watch(mockDebugStateProvider);
    final debugController = ref.read(mockDebugStateProvider.notifier);
    final deviceId = ref.watch(deviceIdentityProvider).getDeviceId();
    final languageCode = context.locale.languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'settings.title'.tr(),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: ext.textPrimary,
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(ext.md),
        children: [
          _SectionTitle(title: 'settings.sections.api'.tr()),
          _SettingsCard(
            child: SwitchListTile(
              title: Text('settings.use_real_api'.tr()),
              subtitle: Text(
                useRealApi
                    ? 'settings.use_real_api_subtitle_on'.tr()
                    : 'settings.use_real_api_subtitle_off'.tr(),
              ),
              value: useRealApi,
              onChanged: (value) {
                ref
                    .read(apiModeControllerProvider.notifier)
                    .toggleUseRealApi(value);
              },
            ),
          ),
          SizedBox(height: ext.lg),
          _SectionTitle(title: 'settings.sections.appearance'.tr()),
          _SettingsCard(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(ext.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'settings.language'.tr(),
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: ext.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ext.sm),
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<String>(
                          segments: [
                            ButtonSegment<String>(
                              value: 'en',
                              label: Text('settings.language_en'.tr()),
                            ),
                            ButtonSegment<String>(
                              value: 'bn',
                              label: Text('settings.language_bn'.tr()),
                            ),
                          ],
                          selected: {languageCode == 'bn' ? 'bn' : 'en'},
                          onSelectionChanged: (selection) {
                            final code = selection.first;
                            context.setLocale(
                              code == 'bn'
                                  ? const Locale('bn', 'BD')
                                  : const Locale('en', 'US'),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: ext.borderSubtle),
                Padding(
                  padding: EdgeInsets.all(ext.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'settings.theme'.tr(),
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: ext.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ext.sm),
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<ThemeMode>(
                          segments: [
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.system,
                              label: Text('settings.theme_system'.tr()),
                            ),
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.light,
                              label: Text('settings.theme_light'.tr()),
                            ),
                            ButtonSegment<ThemeMode>(
                              value: ThemeMode.dark,
                              label: Text('settings.theme_dark'.tr()),
                            ),
                          ],
                          selected: {themeMode},
                          onSelectionChanged: (selection) {
                            ref
                                .read(appThemeModeProvider.notifier)
                                .setThemeMode(selection.first);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: ext.lg),
          _SectionTitle(title: 'settings.sections.debug'.tr()),
          Padding(
            padding: EdgeInsets.only(bottom: ext.sm),
            child: Text(
              'settings.debug_note'.tr(),
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: ext.textMuted),
            ),
          ),
          _SettingsCard(
            child: Column(
              children: [
                SwitchListTile(
                  title: Text('settings.fail_next_load'.tr()),
                  subtitle: Text('settings.fail_next_load_subtitle'.tr()),
                  value: debugState.failNextLoad,
                  onChanged: useRealApi
                      ? null
                      : debugController.setFailNextLoad,
                ),
                Divider(height: 1, color: ext.borderSubtle),
                SwitchListTile(
                  title: Text('settings.fail_next_save'.tr()),
                  subtitle: Text('settings.fail_next_save_subtitle'.tr()),
                  value: debugState.failNextSave,
                  onChanged: useRealApi
                      ? null
                      : debugController.setFailNextSave,
                ),
                Divider(height: 1, color: ext.borderSubtle),
                SwitchListTile(
                  title: Text('settings.empty_next_load'.tr()),
                  subtitle: Text('settings.empty_next_load_subtitle'.tr()),
                  value: debugState.emptyNextLoad,
                  onChanged: useRealApi
                      ? null
                      : debugController.setEmptyNextLoad,
                ),
                Divider(height: 1, color: ext.borderSubtle),
                ListTile(
                  leading: Icon(Icons.restart_alt_rounded, color: ext.primary),
                  title: Text('settings.reset_mock_reads'.tr()),
                  subtitle: Text('settings.reset_mock_reads_subtitle'.tr()),
                  enabled: !useRealApi,
                  onTap: useRealApi
                      ? null
                      : () async {
                          await debugController.resetReadFlags();
                          ref
                              .read(noticesControllerProvider.notifier)
                              .loadNotices(clearNotices: true);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'settings.reset_mock_reads_done'.tr(),
                                  ),
                                ),
                              );
                          }
                        },
                ),
              ],
            ),
          ),
          SizedBox(height: ext.lg),
          _SectionTitle(title: 'settings.sections.about'.tr()),
          _SettingsCard(
            child: ListTile(
              leading: Icon(Icons.perm_device_info, color: ext.textMuted),
              title: Text('settings.device_id'.tr()),
              subtitle: SelectableText(
                deviceId,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: ext.textMuted),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;
    return Padding(
      padding: EdgeInsets.only(bottom: ext.sm),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: ext.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;
    return Material(
      color: ext.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ext.cardRadius),
        side: BorderSide(color: ext.borderSubtle),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}
