import 'package:easy_localization/easy_localization.dart';

/// Parses both "HH:mm:ss" (Mock JSON) and ISO-8601 timestamps (Laravel API)
/// and formats them into calm, localized relative labels.
class NoticeTimeFormatter {
  const NoticeTimeFormatter._();

  static final RegExp _timeOnlyPattern = RegExp(
    r'^(\d{1,2}):(\d{2})(?::(\d{2}))?$',
  );

  static const List<String> _enMonths = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<String> _bnMonths = [
    'জানু',
    'ফেব্রু',
    'মার্চ',
    'এপ্রিল',
    'মে',
    'জুন',
    'জুলাই',
    'আগস্ট',
    'সেপ্টে',
    'অক্টো',
    'নভে',
    'ডিসে',
  ];

  static const Map<String, String> _bnDigits = {
    '0': '০',
    '1': '১',
    '2': '২',
    '3': '৩',
    '4': '৪',
    '5': '৫',
    '6': '৬',
    '7': '৭',
    '8': '৮',
    '9': '৯',
  };

  /// Converts ASCII digits to Bengali numerals when languageCode is 'bn'.
  static String localizeDigits(String input, String languageCode) {
    if (languageCode != 'bn') {
      return input;
    }

    final buffer = StringBuffer();
    for (final rune in input.runes) {
      final char = String.fromCharCode(rune);
      buffer.write(_bnDigits[char] ?? char);
    }
    return buffer.toString();
  }

  /// Parses either "HH:mm:ss" or full ISO-8601 date-time string into local DateTime.
  static DateTime? parseTimestamp(String rawTimestamp, {DateTime? anchorNow}) {
    final trimmed = rawTimestamp.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    final timeMatch = _timeOnlyPattern.firstMatch(trimmed);
    if (timeMatch != null) {
      final now = anchorNow ?? DateTime.now();
      final hour = int.tryParse(timeMatch.group(1) ?? '');
      final minute = int.tryParse(timeMatch.group(2) ?? '');
      final second = int.tryParse(timeMatch.group(3) ?? '0') ?? 0;

      if (hour == null ||
          minute == null ||
          hour > 23 ||
          minute > 59 ||
          second > 59) {
        return null;
      }

      final candidate = DateTime(
        now.year,
        now.month,
        now.day,
        hour,
        minute,
        second,
      );
      if (candidate.isAfter(now.add(const Duration(minutes: 5)))) {
        return candidate.subtract(const Duration(days: 1));
      }
      return candidate;
    }

    final parsedIso = DateTime.tryParse(trimmed);
    return parsedIso?.toLocal();
  }

  /// Formats a timestamp string into a localized human-readable label.
  static String format(
    String rawTimestamp, {
    required String languageCode,
    DateTime? now,
  }) {
    final referenceNow = (now ?? DateTime.now()).toLocal();
    final parsed = parseTimestamp(rawTimestamp, anchorNow: referenceNow);

    if (parsed == null) {
      return rawTimestamp;
    }

    final difference = referenceNow.difference(parsed);
    if (difference.inSeconds < 60 && !difference.isNegative) {
      return 'notices.time.just_now'.tr();
    }

    if (difference.inMinutes < 60 && !difference.isNegative) {
      final minutes = localizeDigits('${difference.inMinutes}', languageCode);
      return 'notices.time.minutes_ago'.tr(args: [minutes]);
    }

    final todayStart = DateTime(
      referenceNow.year,
      referenceNow.month,
      referenceNow.day,
    );
    final parsedDate = DateTime(parsed.year, parsed.month, parsed.day);
    final calendarDayDiff = todayStart.difference(parsedDate).inDays;

    if (calendarDayDiff == 0 &&
        difference.inHours < 24 &&
        !difference.isNegative) {
      final hours = localizeDigits('${difference.inHours}', languageCode);
      return 'notices.time.hours_ago'.tr(args: [hours]);
    }

    if (calendarDayDiff == 1) {
      return 'notices.time.yesterday'.tr();
    }

    if (calendarDayDiff > 1 && calendarDayDiff < 7) {
      final days = localizeDigits('$calendarDayDiff', languageCode);
      return 'notices.time.days_ago'.tr(args: [days]);
    }

    final day = localizeDigits('${parsed.day}', languageCode);
    final monthIndex = (parsed.month - 1).clamp(0, 11);
    if (languageCode == 'bn') {
      return '$day ${_bnMonths[monthIndex]}';
    }
    return '${_enMonths[monthIndex]} $day';
  }
}
