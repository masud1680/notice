import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/theme/notice_theme_extension.dart';
import '../../../../core/utils/notice_time_formatter.dart';
import '../../domain/entities/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isInFlight,
    required this.serverTime,
    required this.onTap,
    required this.onSwipeToggleRead,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isInFlight;
  final DateTime? serverTime;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;
    final languageCode = context.locale.languageCode;
    final isUnread = !notice.isRead;

    final cardContent = Material(
      color: isUnread ? ext.unreadTint : ext.readSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ext.cardRadius),
        side: BorderSide(
          color: isUnread
              ? ext.primary.withValues(alpha: 0.45)
              : ext.borderSubtle,
          width: isUnread ? 1.5 : 1.0,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: Padding(
            padding: EdgeInsets.all(ext.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _NoticeHeaderRow(
                  notice: notice,
                  isUnread: isUnread,
                  languageCode: languageCode,
                  serverTime: serverTime,
                ),
                SizedBox(height: ext.sm),
                _NoticeTitleRow(
                  title: notice.localizedTitle(languageCode),
                  isUnread: isUnread,
                  isExpanded: isExpanded,
                ),
                if (!isExpanded) ...[
                  SizedBox(height: ext.xs),
                  Text(
                    notice.localizedBody(languageCode),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: ext.textMuted),
                  ),
                ],
                if (isExpanded) ...[
                  SizedBox(height: ext.sm + ext.xs),
                  Text(
                    notice.localizedBody(languageCode),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isUnread ? ext.textPrimary : ext.textMuted,
                      height: 1.5,
                    ),
                  ),
                  if (notice.attachmentUrl != null &&
                      notice.attachmentUrl!.isNotEmpty) ...[
                    SizedBox(height: ext.md),
                    _AttachmentChip(url: notice.attachmentUrl!),
                  ],
                ],
              ],
            ),
          ),
        ),
      ),
    );

    // Bonus: Swipe left or right to mark read/unread with Undo Snackbar.
    return Dismissible(
      key: ValueKey('swipe_${notice.id}'),
      direction: isInFlight
          ? DismissDirection.none
          : DismissDirection.horizontal,
      confirmDismiss: (_) async {
        onSwipeToggleRead();
        return false;
      },
      background: _SwipeActionBackground(
        isUnread: isUnread,
        alignment: Alignment.centerLeft,
      ),
      secondaryBackground: _SwipeActionBackground(
        isUnread: isUnread,
        alignment: Alignment.centerRight,
      ),
      child: cardContent,
    );
  }
}

class _NoticeHeaderRow extends StatelessWidget {
  const _NoticeHeaderRow({
    required this.notice,
    required this.isUnread,
    required this.languageCode,
    required this.serverTime,
  });

  final Notice notice;
  final bool isUnread;
  final String languageCode;
  final DateTime? serverTime;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;
    final formattedTime = NoticeTimeFormatter.format(
      notice.publishedAt,
      languageCode: languageCode,
      now: serverTime,
    );

    return Row(
      children: [
        if (isUnread) ...[
          // Non-color cue #1: solid leading dot
          Container(
            width: ext.sm + 2,
            height: ext.sm + 2,
            decoration: BoxDecoration(
              color: ext.primary,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: ext.sm),
          // Non-color cue #2: localized "New" badge
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ext.sm,
              vertical: ext.xs / 2,
            ),
            decoration: BoxDecoration(
              color: ext.badgeBackground,
              borderRadius: BorderRadius.circular(ext.chipRadius),
            ),
            child: Text(
              'notices.new_badge'.tr(),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: ext.badgeText,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(width: ext.sm),
        ],
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: ext.sm,
            vertical: ext.xs / 2,
          ),
          decoration: BoxDecoration(
            color: isUnread
                ? ext.surface.withValues(alpha: 0.75)
                : ext.scaffoldBackground,
            borderRadius: BorderRadius.circular(ext.chipRadius),
            border: Border.all(color: ext.borderSubtle),
          ),
          child: Text(
            notice.category.translationKey.tr(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: isUnread ? ext.textPrimary : ext.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const Spacer(),
        Text(
          formattedTime,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: ext.textMuted),
        ),
      ],
    );
  }
}

class _NoticeTitleRow extends StatelessWidget {
  const _NoticeTitleRow({
    required this.title,
    required this.isUnread,
    required this.isExpanded,
  });

  final String title;
  final bool isUnread;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: isExpanded ? null : 2,
            overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              // Non-color cue #3: bold title when unread, regular when read
              fontWeight: isUnread ? FontWeight.w700 : FontWeight.w400,
              color: isUnread ? ext.textPrimary : ext.textMuted,
            ),
          ),
        ),
        SizedBox(width: ext.sm),
        Icon(
          isExpanded
              ? Icons.keyboard_arrow_up_rounded
              : Icons.keyboard_arrow_down_rounded,
          color: ext.textMuted,
          size: 20,
        ),
      ],
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.url});

  final String url;

  Future<void> _openAttachment(BuildContext context) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      return;
    }
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text('notices.attachment_open_failed'.tr())),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;

    return ActionChip(
      avatar: Icon(Icons.attach_file_rounded, size: 18, color: ext.primary),
      label: Text(
        'notices.attachment'.tr(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: ext.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
      backgroundColor: ext.surface,
      side: BorderSide(color: ext.primary.withValues(alpha: 0.4)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ext.chipRadius),
      ),
      onPressed: () => _openAttachment(context),
    );
  }
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.isUnread,
    required this.alignment,
  });

  final bool isUnread;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;
    final label = isUnread
        ? 'notices.swipe_mark_read'.tr()
        : 'notices.swipe_mark_unread'.tr();
    final icon = isUnread
        ? Icons.mark_email_read_outlined
        : Icons.mark_email_unread_outlined;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: ext.md),
      decoration: BoxDecoration(
        color: isUnread
            ? ext.primary.withValues(alpha: 0.14)
            : ext.borderSubtle.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(ext.cardRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: ext.primary, size: 20),
          SizedBox(width: ext.sm),
          Text(
            label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: ext.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
