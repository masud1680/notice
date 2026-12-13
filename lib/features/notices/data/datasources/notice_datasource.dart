import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';

abstract interface class NoticeDataSource {
  Future<NoticeListResult> getNotices({
    NoticeFilter filter = NoticeFilter.all,
    NoticeCategory? category,
  });

  Future<void> markAsRead(String noticeId);

  Future<void> markAsUnread(String noticeId);

  Future<void> markAllAsRead();
}
