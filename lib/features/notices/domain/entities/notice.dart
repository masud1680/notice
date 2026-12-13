import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory {
  classes,
  exams,
  general;

  static NoticeCategory fromRaw(String raw) {
    switch (raw.trim().toLowerCase()) {
      case 'classes':
        return NoticeCategory.classes;
      case 'exams':
        return NoticeCategory.exams;
      default:
        return NoticeCategory.general;
    }
  }

  String get translationKey {
    switch (this) {
      case NoticeCategory.classes:
        return 'notices.filters.classes';
      case NoticeCategory.exams:
        return 'notices.filters.exams';
      case NoticeCategory.general:
        return 'notices.filters.general';
    }
  }
}

@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    String? attachmentUrl,
    required String publishedAt,
    required bool isRead,
  }) = _Notice;

  String localizedTitle(String languageCode) {
    return languageCode == 'bn' ? titleBn : titleEn;
  }

  String localizedBody(String languageCode) {
    return languageCode == 'bn' ? bodyBn : bodyEn;
  }
}
