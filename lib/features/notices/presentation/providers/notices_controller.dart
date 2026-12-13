import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/network_exceptions.dart';
import '../../../api_settings/presentation/providers/api_mode_provider.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import 'notices_state.dart';

part 'notices_controller.g.dart';

@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  /// Epoch Guard: incremented whenever API mode switches or a fresh load starts.
  /// Any in-flight response from an older epoch is safely discarded.
  int _requestEpoch = 0;
  int _feedbackCounter = 0;

  @override
  NoticesState build() {
    ref.listen(apiModeControllerProvider, (previous, next) {
      if (previous != next) {
        loadNotices(clearNotices: true);
      }
    });

    Future<void>.microtask(loadNotices);
    return const NoticesState(isLoading: true);
  }

  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  Future<void> loadNotices({bool clearNotices = false}) async {
    final epoch = ++_requestEpoch;

    state = state.copyWith(
      allNotices: clearNotices ? const [] : state.allNotices,
      expandedIds: clearNotices ? const {} : state.expandedIds,
      isLoading: true,
      errorMessageKey: null,
    );

    try {
      final result = await _repository.getNotices();
      if (!ref.mounted || epoch != _requestEpoch) {
        return;
      }

      state = state.copyWith(
        allNotices: result.notices,
        serverTime: result.serverTime,
        isLoading: false,
        errorMessageKey: null,
      );
    } on AppException catch (error) {
      if (!ref.mounted || epoch != _requestEpoch) {
        return;
      }
      state = state.copyWith(
        isLoading: false,
        errorMessageKey: error.messageKey,
      );
    } catch (_) {
      if (!ref.mounted || epoch != _requestEpoch) {
        return;
      }
      state = state.copyWith(
        isLoading: false,
        errorMessageKey: 'notices.error.subtitle',
      );
    }
  }

  Future<void> refresh() async {
    if (state.isLoading) {
      return;
    }
    await loadNotices();
  }

  void setFilter(NoticeFilter filter) {
    if (state.activeFilter == filter) {
      return;
    }
    state = state.copyWith(activeFilter: filter);
  }

  void setCategory(NoticeCategory? category) {
    if (state.selectedCategory == category) {
      return;
    }
    state = state.copyWith(selectedCategory: category);
  }

  void clearFilters() {
    state = state.copyWith(
      activeFilter: NoticeFilter.all,
      selectedCategory: null,
    );
  }

  /// Expands or collapses a notice card in place.
  /// If an unread notice is expanded, triggers optimistic mark-as-read.
  Future<void> toggleExpandAndMarkRead(String noticeId) async {
    final updatedExpanded = Set<String>.from(state.expandedIds);
    final isCurrentlyExpanded = updatedExpanded.contains(noticeId);

    if (isCurrentlyExpanded) {
      updatedExpanded.remove(noticeId);
    } else {
      updatedExpanded.add(noticeId);
    }

    state = state.copyWith(expandedIds: updatedExpanded);

    if (!isCurrentlyExpanded) {
      final notice = _findNotice(noticeId);
      if (notice != null && !notice.isRead) {
        await markAsRead(noticeId, showUndoSnackbar: false);
      }
    }
  }

  Future<void> markAsRead(
    String noticeId, {
    bool showUndoSnackbar = false,
  }) async {
    // Double-Tap Protection: ignore duplicate requests while in flight.
    if (state.inFlightIds.contains(noticeId) || state.isMarkingAll) {
      return;
    }

    final target = _findNotice(noticeId);
    if (target == null || target.isRead) {
      return;
    }

    final epoch = _requestEpoch;
    // Rollback Snapshot: save exact previous list before optimistic update.
    final previousNotices = state.allNotices;

    // Optimistic UI Update: mark read immediately so badge and card update right away.
    state = state.copyWith(
      allNotices: _replaceNoticeReadState(previousNotices, noticeId, true),
      inFlightIds: {...state.inFlightIds, noticeId},
    );

    try {
      await _repository.markAsRead(noticeId);
      if (!ref.mounted || epoch != _requestEpoch) {
        return;
      }

      state = state.copyWith(
        inFlightIds: _removeInFlight(state.inFlightIds, noticeId),
        feedbackEvent: showUndoSnackbar
            ? _newEvent(
                type: NoticeFeedbackType.markedReadUndo,
                messageKey: 'notices.marked_read_message',
                noticeId: noticeId,
              )
            : state.feedbackEvent,
      );
    } catch (_) {
      if (!ref.mounted || epoch != _requestEpoch) {
        return;
      }

      // Restore exact snapshot and show friendly Retry Snackbar.
      state = state.copyWith(
        allNotices: previousNotices,
        inFlightIds: _removeInFlight(state.inFlightIds, noticeId),
        feedbackEvent: _newEvent(
          type: NoticeFeedbackType.saveFailedRetry,
          messageKey: 'notices.error.save_failed',
          noticeId: noticeId,
          retryAction: RetryActionType.markRead,
        ),
      );
    }
  }

  Future<void> markAsUnread(
    String noticeId, {
    bool showUndoSnackbar = false,
  }) async {
    // Double-Tap Protection: ignore duplicate requests while in flight.
    if (state.inFlightIds.contains(noticeId) || state.isMarkingAll) {
      return;
    }

    final target = _findNotice(noticeId);
    if (target == null || !target.isRead) {
      return;
    }

    final epoch = _requestEpoch;
    // Rollback Snapshot: save exact previous list before optimistic update.
    final previousNotices = state.allNotices;

    // Optimistic UI Update: mark unread immediately.
    state = state.copyWith(
      allNotices: _replaceNoticeReadState(previousNotices, noticeId, false),
      inFlightIds: {...state.inFlightIds, noticeId},
    );

    try {
      await _repository.markAsUnread(noticeId);
      if (!ref.mounted || epoch != _requestEpoch) {
        return;
      }

      state = state.copyWith(
        inFlightIds: _removeInFlight(state.inFlightIds, noticeId),
        feedbackEvent: showUndoSnackbar
            ? _newEvent(
                type: NoticeFeedbackType.markedUnreadUndo,
                messageKey: 'notices.marked_unread_message',
                noticeId: noticeId,
              )
            : state.feedbackEvent,
      );
    } catch (_) {
      if (!ref.mounted || epoch != _requestEpoch) {
        return;
      }

      state = state.copyWith(
        allNotices: previousNotices,
        inFlightIds: _removeInFlight(state.inFlightIds, noticeId),
        feedbackEvent: _newEvent(
          type: NoticeFeedbackType.saveFailedRetry,
          messageKey: 'notices.error.save_failed',
          noticeId: noticeId,
          retryAction: RetryActionType.markUnread,
        ),
      );
    }
  }

  Future<void> markAllAsRead() async {
    // Double-Tap Protection: prevent concurrent mark-all-read calls.
    if (state.isMarkingAll || !state.hasUnread) {
      return;
    }

    final epoch = _requestEpoch;
    // Rollback Snapshot: capture current notices before marking all read.
    final previousNotices = state.allNotices;

    // Optimistic UI Update: mark every notice read immediately.
    state = state.copyWith(
      allNotices: previousNotices
          .map((notice) => notice.copyWith(isRead: true))
          .toList(),
      isMarkingAll: true,
    );

    try {
      await _repository.markAllAsRead();
      if (!ref.mounted || epoch != _requestEpoch) {
        return;
      }

      state = state.copyWith(
        isMarkingAll: false,
        feedbackEvent: _newEvent(
          type: NoticeFeedbackType.markedAllRead,
          messageKey: 'notices.marked_all_read_message',
        ),
      );
    } catch (_) {
      if (!ref.mounted || epoch != _requestEpoch) {
        return;
      }

      state = state.copyWith(
        allNotices: previousNotices,
        isMarkingAll: false,
        feedbackEvent: _newEvent(
          type: NoticeFeedbackType.saveFailedRetry,
          messageKey: 'notices.error.save_failed',
          retryAction: RetryActionType.markAllRead,
        ),
      );
    }
  }

  Future<void> retryEvent(NoticeFeedbackEvent event) async {
    switch (event.retryAction) {
      case RetryActionType.markRead:
        if (event.noticeId != null) {
          await markAsRead(event.noticeId!);
        }
      case RetryActionType.markUnread:
        if (event.noticeId != null) {
          await markAsUnread(event.noticeId!);
        }
      case RetryActionType.markAllRead:
        await markAllAsRead();
      case null:
        break;
    }
  }

  Notice? _findNotice(String noticeId) {
    for (final notice in state.allNotices) {
      if (notice.id == noticeId) {
        return notice;
      }
    }
    return null;
  }

  List<Notice> _replaceNoticeReadState(
    List<Notice> source,
    String noticeId,
    bool isRead,
  ) {
    return source.map((notice) {
      if (notice.id == noticeId) {
        return notice.copyWith(isRead: isRead);
      }
      return notice;
    }).toList();
  }

  Set<String> _removeInFlight(Set<String> source, String noticeId) {
    final copy = Set<String>.from(source);
    copy.remove(noticeId);
    return copy;
  }

  NoticeFeedbackEvent _newEvent({
    required NoticeFeedbackType type,
    required String messageKey,
    String? noticeId,
    RetryActionType? retryAction,
  }) {
    _feedbackCounter++;
    return NoticeFeedbackEvent(
      id: _feedbackCounter,
      type: type,
      messageKey: messageKey,
      noticeId: noticeId,
      retryAction: retryAction,
    );
  }
}
