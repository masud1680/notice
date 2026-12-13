import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/notice_theme_extension.dart';
import '../../../../core/utils/notice_time_formatter.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.activeFilter,
    required this.selectedCategory,
    required this.unreadCount,
    required this.onFilterChanged,
    required this.onCategoryChanged,
  });

  final NoticeFilter activeFilter;
  final NoticeCategory? selectedCategory;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onFilterChanged;
  final ValueChanged<NoticeCategory?> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;
    final languageCode = context.locale.languageCode;
    final localizedCount = NoticeTimeFormatter.localizeDigits(
      '$unreadCount',
      languageCode,
    );

    return Container(
      padding: EdgeInsets.fromLTRB(ext.md, ext.sm, ext.md, ext.sm),
      decoration: BoxDecoration(
        color: ext.scaffoldBackground,
        border: Border(bottom: BorderSide(color: ext.borderSubtle)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _FilterChipButton(
                label: 'notices.filters.all'.tr(),
                isSelected: activeFilter == NoticeFilter.all,
                onTap: () => onFilterChanged(NoticeFilter.all),
              ),
              SizedBox(width: ext.sm),
              _FilterChipButton(
                label: 'notices.filters.unread'.tr(),
                badgeText: unreadCount > 0 ? localizedCount : null,
                isSelected: activeFilter == NoticeFilter.unread,
                onTap: () => onFilterChanged(NoticeFilter.unread),
              ),
            ],
          ),
          SizedBox(height: ext.sm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _CategoryPill(
                  label: 'notices.filters.category_all'.tr(),
                  isSelected: selectedCategory == null,
                  onTap: () => onCategoryChanged(null),
                ),
                SizedBox(width: ext.sm),
                ...NoticeCategory.values.map((category) {
                  return Padding(
                    padding: EdgeInsets.only(right: ext.sm),
                    child: _CategoryPill(
                      label: category.translationKey.tr(),
                      isSelected: selectedCategory == category,
                      onTap: () => onCategoryChanged(
                        selectedCategory == category ? null : category,
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.badgeText,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(ext.chipRadius),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: ext.md, vertical: ext.sm),
        decoration: BoxDecoration(
          color: isSelected ? ext.primary : ext.surface,
          borderRadius: BorderRadius.circular(ext.chipRadius),
          border: Border.all(
            color: isSelected ? ext.primary : ext.borderSubtle,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: isSelected ? Colors.white : ext.textPrimary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            if (badgeText != null) ...[
              SizedBox(width: ext.sm - ext.xs / 2),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ext.sm,
                  vertical: ext.xs / 2,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withValues(alpha: 0.24)
                      : ext.unreadTint,
                  borderRadius: BorderRadius.circular(ext.chipRadius),
                ),
                child: Text(
                  badgeText!,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: isSelected ? Colors.white : ext.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CategoryPill extends StatelessWidget {
  const _CategoryPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ext = context.noticeTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(ext.chipRadius),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ext.md - ext.xs,
          vertical: ext.xs + ext.xs / 2,
        ),
        decoration: BoxDecoration(
          color: isSelected ? ext.unreadTint : Colors.transparent,
          borderRadius: BorderRadius.circular(ext.chipRadius),
          border: Border.all(
            color: isSelected ? ext.primary : ext.borderSubtle,
          ),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: isSelected ? ext.primary : ext.textMuted,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
