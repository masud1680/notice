import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';

part 'notices_state.freezed.dart';

enum NoticeFeedbackType {
  saveFailedRetry,
  markedReadUndo,
  markedUnreadUndo,
  markedAllRead,
}

enum RetryActionType { markRead, markUnread, markAllRead }

@freezed
abstract class NoticeFeedbackEvent with _$NoticeFeedbackEvent {
  const factory NoticeFeedbackEvent({
    required int id,
    required NoticeFeedbackType type,
    required String messageKey,
    String? noticeId,
    RetryActionType? retryAction,
  }) = _NoticeFeedbackEvent;
}

@freezed
abstract class NoticesState with _$NoticesState {
  const NoticesState._();

  const factory NoticesState({
    @Default(<Notice>[]) List<Notice> allNotices,
    @Default(true) bool isLoading,
    String? errorMessageKey,
    @Default(NoticeFilter.all) NoticeFilter activeFilter,
    NoticeCategory? selectedCategory,
    @Default(<String>{}) Set<String> expandedIds,
    @Default(<String>{}) Set<String> inFlightIds,
    @Default(false) bool isMarkingAll,
    DateTime? serverTime,
    NoticeFeedbackEvent? feedbackEvent,
  }) = _NoticesState;

  int get unreadCount => allNotices.where((notice) => !notice.isRead).length;

  bool get hasUnread => unreadCount > 0;

  List<Notice> get visibleNotices {
    return allNotices.where((notice) {
      if (activeFilter == NoticeFilter.unread &&
          notice.isRead &&
          !expandedIds.contains(notice.id)) {
        return false;
      }
      if (selectedCategory != null && notice.category != selectedCategory) {
        return false;
      }
      return true;
    }).toList();
  }
}
