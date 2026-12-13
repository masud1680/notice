import '../../../../core/network/connectivity_checker.dart';
import '../../../../core/network/network_exceptions.dart';
import '../../../api_settings/domain/api_mode.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/notice_datasource.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required ConnectivityChecker connectivityChecker,
    required ApiMode Function() readApiMode,
    required NoticeDataSource mockDataSource,
    required NoticeDataSource remoteDataSource,
  }) : _connectivityChecker = connectivityChecker,
       _readApiMode = readApiMode,
       _mockDataSource = mockDataSource,
       _remoteDataSource = remoteDataSource;

  final ConnectivityChecker _connectivityChecker;
  final ApiMode Function() _readApiMode;
  final NoticeDataSource _mockDataSource;
  final NoticeDataSource _remoteDataSource;

  NoticeDataSource get _activeDataSource {
    // Explicit routing based on user setting; never silently fall back to Mock.
    return _readApiMode() == ApiMode.real ? _remoteDataSource : _mockDataSource;
  }

  /// Offline Connectivity Gate:
  /// Verify network availability in BOTH Mock and Real API modes so offline
  /// error states and retry flows behave consistently everywhere.
  Future<void> _ensureOnline() async {
    final isOnline = await _connectivityChecker.hasConnection();
    if (!isOnline) {
      throw AppException.offline();
    }
  }

  @override
  Future<NoticeListResult> getNotices({
    NoticeFilter filter = NoticeFilter.all,
    NoticeCategory? category,
  }) async {
    await _ensureOnline();
    return _activeDataSource.getNotices(filter: filter, category: category);
  }

  @override
  Future<void> markAsRead(String noticeId) async {
    await _ensureOnline();
    return _activeDataSource.markAsRead(noticeId);
  }

  @override
  Future<void> markAsUnread(String noticeId) async {
    await _ensureOnline();
    return _activeDataSource.markAsUnread(noticeId);
  }

  @override
  Future<void> markAllAsRead() async {
    await _ensureOnline();
    return _activeDataSource.markAllAsRead();
  }
}
