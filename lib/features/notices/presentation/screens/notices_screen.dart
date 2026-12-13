import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/notice_theme_extension.dart';
import '../../../api_settings/domain/api_mode.dart';
import '../../../api_settings/presentation/providers/api_mode_provider.dart';
import '../providers/notices_controller.dart';
import '../providers/notices_state.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_empty_view.dart';
import '../widgets/notice_error_view.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notice_skeleton_list.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ext = context.noticeTheme;
    final state = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);
    final apiMode = ref.watch(apiModeControllerProvider);

    ref.listen<NoticeFeedbackEvent?>(
      noticesControllerProvider.select((s) => s.feedbackEvent),
      (previous, next) {
        if (next == null || next.id == previous?.id) {
          return;
        }
        _showFeedbackSnackbar(context, controller, next);
      },
    );

    return Scaffold(
      appBar: AppBar(
        titleSpacing: ext.md,
        title: Row(
          children: [
            Text(
              'notices.title'.tr(),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: ext.textPrimary,
              ),
            ),
            SizedBox(width: ext.sm),
            _ApiModeBadge(apiMode: apiMode),
          ],
        ),
        actions: [
          if (state.hasUnread && !state.isLoading)
            TextButton(
              onPressed: state.isMarkingAll ? null : controller.markAllAsRead,
              child: state.isMarkingAll
                  ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: ext.primary,
                      ),
                    )
                  : Text('notices.mark_all_read'.tr()),
            ),
          IconButton(
            tooltip: 'settings.title'.tr(),
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: Column(
        children: [
          if (!state.isLoading && state.errorMessageKey == null)
            NoticeFilterBar(
              activeFilter: state.activeFilter,
              selectedCategory: state.selectedCategory,
              unreadCount: state.unreadCount,
              onFilterChanged: controller.setFilter,
              onCategoryChanged: controller.setCategory,
            ),
          Expanded(
            child: _NoticesBody(state: state, controller: controller),
          ),
        ],
      ),
    );
  }

  void _showFeedbackSnackbar(
    BuildContext context,
    NoticesController controller,
    NoticeFeedbackEvent event,
  ) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    SnackBarAction? action;
    if (event.type == NoticeFeedbackType.saveFailedRetry) {
      action = SnackBarAction(
        label: 'notices.actions.retry'.tr(),
        onPressed: () => controller.retryEvent(event),
      );
    } else if (event.type == NoticeFeedbackType.markedReadUndo &&
        event.noticeId != null) {
      action = SnackBarAction(
        label: 'notices.actions.undo'.tr(),
        onPressed: () => controller.markAsUnread(event.noticeId!),
      );
    } else if (event.type == NoticeFeedbackType.markedUnreadUndo &&
        event.noticeId != null) {
      action = SnackBarAction(
        label: 'notices.actions.undo'.tr(),
        onPressed: () => controller.markAsRead(event.noticeId!),
      );
    }

    messenger.showSnackBar(
      SnackBar(content: Text(event.messageKey.tr()), action: action),
    );
  }
}

class _ApiModeBadge extends StatelessWidget {
  const _ApiModeBadge({required this.apiMode});

  final ApiMode apiMode;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;
    final isReal = apiMode == ApiMode.real;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: ext.sm, vertical: ext.xs / 2),
      decoration: BoxDecoration(
        color: isReal ? ext.unreadTint : ext.surface,
        borderRadius: BorderRadius.circular(ext.chipRadius),
        border: Border.all(color: isReal ? ext.primary : ext.borderSubtle),
      ),
      child: Text(
        isReal
            ? 'notices.mode_badge.real'.tr()
            : 'notices.mode_badge.mock'.tr(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: isReal ? ext.primary : ext.textMuted,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _NoticesBody extends StatelessWidget {
  const _NoticesBody({required this.state, required this.controller});

  final NoticesState state;
  final NoticesController controller;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;

    if (state.isLoading && state.allNotices.isEmpty) {
      return const NoticeSkeletonList();
    }

    if (state.errorMessageKey != null) {
      return NoticeErrorView(
        messageKey: state.errorMessageKey!,
        onRetry: controller.refresh,
      );
    }

    final visibleNotices = state.visibleNotices;
    if (visibleNotices.isEmpty) {
      return RefreshIndicator(
        onRefresh: controller.refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(height: ext.lg * 2),
            NoticeEmptyView(
              hasAnyNotices: state.allNotices.isNotEmpty,
              activeFilter: state.activeFilter,
              selectedCategory: state.selectedCategory,
              onShowAll: controller.clearFilters,
              onRefresh: controller.refresh,
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: controller.refresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(ext.md),
        itemCount: visibleNotices.length,
        separatorBuilder: (_, _) => SizedBox(height: ext.sm + ext.xs),
        itemBuilder: (context, index) {
          final notice = visibleNotices[index];
          return NoticeCard(
            notice: notice,
            isExpanded: state.expandedIds.contains(notice.id),
            isInFlight: state.inFlightIds.contains(notice.id),
            serverTime: state.serverTime,
            onTap: () => controller.toggleExpandAndMarkRead(notice.id),
            onSwipeToggleRead: () {
              if (notice.isRead) {
                controller.markAsUnread(notice.id, showUndoSnackbar: true);
              } else {
                controller.markAsRead(notice.id, showUndoSnackbar: true);
              }
            },
          );
        },
      ),
    );
  }
}
