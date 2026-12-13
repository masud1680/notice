import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/notice_theme_extension.dart';

class NoticeErrorView extends StatelessWidget {
  const NoticeErrorView({
    super.key,
    required this.messageKey,
    required this.onRetry,
  });

  final String messageKey;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;
    final isOffline = messageKey == 'notices.error.offline';

    return Center(
      child: Padding(
        padding: EdgeInsets.all(ext.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(ext.md),
              decoration: BoxDecoration(
                color: ext.error.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isOffline ? Icons.wifi_off_rounded : Icons.cloud_off_rounded,
                size: 40,
                color: ext.error,
              ),
            ),
            SizedBox(height: ext.md),
            Text(
              'notices.error.title'.tr(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: ext.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: ext.sm),
            Text(
              messageKey.tr(),
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: ext.textMuted),
            ),
            SizedBox(height: ext.lg),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text('notices.actions.retry'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
