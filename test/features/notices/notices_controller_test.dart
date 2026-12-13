import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice/core/network/network_exceptions.dart';
import 'package:notice/features/api_settings/domain/api_mode.dart';
import 'package:notice/features/api_settings/presentation/providers/api_mode_provider.dart';
import 'package:notice/features/notices/domain/entities/notice.dart';
import 'package:notice/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice/features/notices/presentation/providers/notices_controller.dart';
import 'package:notice/features/notices/presentation/providers/notices_state.dart';

class _InMemoryApiModeStorage implements ApiModeStorage {
  ApiMode _mode = ApiMode.mock;

  @override
  ApiMode loadMode() => _mode;

  @override
  Future<void> saveMode(ApiMode mode) async {
    _mode = mode;
  }
}

class _FakeNoticeRepository implements NoticeRepository {
  List<Notice> noticesToReturn = const [
    Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: 'Body 1',
      bodyBn: 'বডি ১',
      publishedAt: '09:45:00',
      isRead: false,
    ),
    Notice(
      id: 'n_002',
      category: NoticeCategory.exams,
      titleEn: 'Exam reminder',
      titleBn: 'পরীক্ষার অনুস্মারক',
      bodyEn: 'Body 2',
      bodyBn: 'বডি ২',
      publishedAt: '08:15:00',
      isRead: false,
    ),
    Notice(
      id: 'n_003',
      category: NoticeCategory.general,
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Body 3',
      bodyBn: 'বডি ৩',
      publishedAt: '07:00:00',
      isRead: true,
    ),
  ];

  int getNoticesCallCount = 0;
  int markReadCallCount = 0;
  int markAllReadCallCount = 0;

  Completer<NoticeListResult>? customGetCompleter;
  Completer<void>? markReadCompleter;
  Completer<void>? markAllReadCompleter;
  bool shouldFailMarkRead = false;
  bool shouldFailMarkAllRead = false;

  @override
  Future<NoticeListResult> getNotices({
    NoticeFilter filter = NoticeFilter.all,
    NoticeCategory? category,
  }) async {
    getNoticesCallCount++;
    if (customGetCompleter != null) {
      return customGetCompleter!.future;
    }
    return NoticeListResult(notices: noticesToReturn);
  }

  @override
  Future<void> markAsRead(String noticeId) async {
    markReadCallCount++;
    if (markReadCompleter != null) {
      await markReadCompleter!.future;
    }
    if (shouldFailMarkRead) {
      throw AppException.saveFailed();
    }
  }

  @override
  Future<void> markAsUnread(String noticeId) async {}

  @override
  Future<void> markAllAsRead() async {
    markAllReadCallCount++;
    if (markAllReadCompleter != null) {
      await markAllReadCompleter!.future;
    }
    if (shouldFailMarkAllRead) {
      throw AppException.saveFailed();
    }
  }
}

ProviderContainer _createContainer(_FakeNoticeRepository repo) {
  final container = ProviderContainer(
    overrides: [
      apiModeStorageProvider.overrideWithValue(_InMemoryApiModeStorage()),
      noticeRepositoryProvider.overrideWithValue(repo),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('optimistically marks notice as read immediately when expanded', () async {
    final repo = _FakeNoticeRepository();
    repo.markReadCompleter = Completer<void>();

    final container = _createContainer(repo);
    container.read(noticesControllerProvider);

    // Wait for initial microtask loadNotices() to finish.
    await Future<void>.delayed(Duration.zero);

    var state = container.read(noticesControllerProvider);
    expect(state.isLoading, isFalse);
    expect(state.unreadCount, 2);

    // Trigger expand + optimistic mark-as-read without awaiting completion yet.
    final future = container
        .read(noticesControllerProvider.notifier)
        .toggleExpandAndMarkRead('n_001');

    state = container.read(noticesControllerProvider);
    expect(state.expandedIds.contains('n_001'), isTrue);
    expect(state.allNotices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
    expect(state.unreadCount, 1);
    expect(state.inFlightIds.contains('n_001'), isTrue);

    repo.markReadCompleter!.complete();
    await future;

    state = container.read(noticesControllerProvider);
    expect(state.inFlightIds.contains('n_001'), isFalse);
    expect(repo.markReadCallCount, 1);
  });

  test(
    'rolls back to previous snapshot and emits Retry event when save fails',
    () async {
      final repo = _FakeNoticeRepository()..shouldFailMarkRead = true;

      final container = _createContainer(repo);
      container.read(noticesControllerProvider);
      await Future<void>.delayed(Duration.zero);

      expect(container.read(noticesControllerProvider).unreadCount, 2);

      await container
          .read(noticesControllerProvider.notifier)
          .toggleExpandAndMarkRead('n_001');

      final state = container.read(noticesControllerProvider);
      // Notice read state is restored to unread (false).
      expect(
        state.allNotices.firstWhere((n) => n.id == 'n_001').isRead,
        isFalse,
      );
      expect(state.unreadCount, 2);
      expect(state.inFlightIds, isEmpty);
      expect(state.feedbackEvent?.type, NoticeFeedbackType.saveFailedRetry);
      expect(state.feedbackEvent?.noticeId, 'n_001');
      expect(state.feedbackEvent?.retryAction, RetryActionType.markRead);
    },
  );

  test(
    'double-tap protection prevents duplicate API calls while in flight',
    () async {
      final repo = _FakeNoticeRepository();
      repo.markReadCompleter = Completer<void>();
      repo.markAllReadCompleter = Completer<void>();

      final container = _createContainer(repo);
      container.read(noticesControllerProvider);
      await Future<void>.delayed(Duration.zero);

      final controller = container.read(noticesControllerProvider.notifier);

      // Rapid double tap on markAsRead for the same notice.
      final firstTap = controller.markAsRead('n_001');
      final secondTap = controller.markAsRead('n_001');

      expect(repo.markReadCallCount, 1);

      repo.markReadCompleter!.complete();
      await Future.wait([firstTap, secondTap]);
      expect(repo.markReadCallCount, 1);

      // Rapid double tap on markAllAsRead.
      final firstAll = controller.markAllAsRead();
      final secondAll = controller.markAllAsRead();

      expect(repo.markAllReadCallCount, 1);

      repo.markAllReadCompleter!.complete();
      await Future.wait([firstAll, secondAll]);
      expect(repo.markAllReadCallCount, 1);
    },
  );

  test(
    'epoch guard ignores stale load response after API mode switches',
    () async {
      final repo = _FakeNoticeRepository();
      final staleCompleter = Completer<NoticeListResult>();
      repo.customGetCompleter = staleCompleter;

      final container = _createContainer(repo);
      container.read(noticesControllerProvider);
      await Future<void>.delayed(Duration.zero);

      // Switch API mode while the first request is still pending.
      final freshNotices = [
        const Notice(
          id: 'real_001',
          category: NoticeCategory.general,
          titleEn: 'Live notice',
          titleBn: 'লাইভ নোটিশ',
          bodyEn: 'From real API',
          bodyBn: 'রিয়েল এপিআই থেকে',
          publishedAt: '10:00:00',
          isRead: false,
        ),
      ];
      repo.customGetCompleter = null;
      repo.noticesToReturn = freshNotices;

      await container
          .read(apiModeControllerProvider.notifier)
          .toggleUseRealApi(true);
      await Future<void>.delayed(Duration.zero);

      // Now complete the stale first request with old data.
      staleCompleter.complete(
        const NoticeListResult(
          notices: [
            Notice(
              id: 'stale_001',
              category: NoticeCategory.classes,
              titleEn: 'Stale notice',
              titleBn: 'পুরানো নোটিশ',
              bodyEn: 'Should be ignored',
              bodyBn: 'উপেক্ষা করা হবে',
              publishedAt: '08:00:00',
              isRead: false,
            ),
          ],
        ),
      );
      await Future<void>.delayed(Duration.zero);

      final state = container.read(noticesControllerProvider);
      expect(state.allNotices.length, 1);
      expect(state.allNotices.first.id, 'real_001');
    },
  );
}
