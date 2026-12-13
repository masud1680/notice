import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/notice_theme_extension.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';

class NoticeEmptyView extends StatelessWidget {
  const NoticeEmptyView({
    super.key,
    required this.hasAnyNotices,
    required this.activeFilter,
    required this.selectedCategory,
    required this.onShowAll,
    required this.onRefresh,
  });

  final bool hasAnyNotices;
  final NoticeFilter activeFilter;
  final NoticeCategory? selectedCategory;
  final VoidCallback onShowAll;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;

    final bool isUnreadOnlyEmpty =
        hasAnyNotices &&
        activeFilter == NoticeFilter.unread &&
        selectedCategory == null;
    final bool isFilteredEmpty = hasAnyNotices && !isUnreadOnlyEmpty;

    final IconData icon = isUnreadOnlyEmpty
        ? Icons.check_circle_outline_rounded
        : Icons.notifications_none_rounded;

    final String title = isUnreadOnlyEmpty
        ? 'notices.empty.unread_title'.tr()
        : isFilteredEmpty
        ? 'notices.empty.category_title'.tr()
        : 'notices.empty.title'.tr();

    final String subtitle = isUnreadOnlyEmpty
        ? 'notices.empty.unread_subtitle'.tr()
        : isFilteredEmpty
        ? 'notices.empty.category_subtitle'.tr()
        : 'notices.empty.subtitle'.tr();

    return Center(
      child: Padding(
        padding: EdgeInsets.all(ext.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(ext.md),
              decoration: BoxDecoration(
                color: ext.unreadTint,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 40, color: ext.primary),
            ),
            SizedBox(height: ext.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: ext.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: ext.sm),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: ext.textMuted),
            ),
            SizedBox(height: ext.lg),
            if (hasAnyNotices)
              OutlinedButton(
                onPressed: onShowAll,
                child: Text('notices.empty.show_all'.tr()),
              )
            else
              OutlinedButton.icon(
                onPressed: onRefresh,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: Text('notices.actions.refresh'.tr()),
              ),
          ],
        ),
      ),
    );
  }
}
