import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../entities/notice.dart';

enum NoticeFilter { all, unread }

class NoticeListResult {
  const NoticeListResult({required this.notices, this.serverTime});

  final List<Notice> notices;
  final DateTime? serverTime;
}

abstract interface class NoticeRepository {
  Future<NoticeListResult> getNotices({
    NoticeFilter filter = NoticeFilter.all,
    NoticeCategory? category,
  });

  Future<void> markAsRead(String noticeId);

  Future<void> markAsUnread(String noticeId);

  Future<void> markAllAsRead();
}

/// Overridden in main() with `NoticeRepositoryImpl`.
final noticeRepositoryProvider = Provider<NoticeRepository>((ref) {
  throw UnimplementedError('noticeRepositoryProvider must be overridden');
});
