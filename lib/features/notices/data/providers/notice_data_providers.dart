import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/api_config.dart';
import '../../../../core/network/connectivity_checker.dart';
import '../../../../core/storage/storage_provider.dart';
import '../../../api_settings/presentation/providers/api_mode_provider.dart';
import '../../domain/entities/mock_debug_state.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/mock_debug_config.dart';
import '../datasources/mock_notice_adapter.dart';
import '../datasources/mock_notice_datasource.dart';
import '../datasources/remote_notice_datasource.dart';
import '../repositories/notice_repository_impl.dart';

final mockNoticeAdapterProvider = Provider<MockNoticeDioAdapter>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  final debugController = ref.watch(mockDebugStateProvider.notifier);
  return MockNoticeDioAdapter(
    preferences: prefs,
    debugConfig: debugController as MockDebugNotifier,
  );
});

final mockDioProvider = Provider<Dio>((ref) {
  final adapter = ref.watch(mockNoticeAdapterProvider);
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local/api/v1'));
  dio.httpClientAdapter = adapter;
  return dio;
});

final remoteDioProvider = Provider<Dio>((ref) {
  final deviceIdentity = ref.watch(deviceIdentityProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: ApiConfig.connectTimeout,
      receiveTimeout: ApiConfig.receiveTimeout,
      headers: {
        'Accept': 'application/json',
        'X-Device-ID': deviceIdentity.getDeviceId(),
      },
    ),
  );
  return dio;
});

final mockNoticeDataSourceProvider = Provider<MockNoticeDataSource>((ref) {
  return MockNoticeDataSource(ref.watch(mockDioProvider));
});

final remoteNoticeDataSourceProvider = Provider<RemoteNoticeDataSource>((ref) {
  return RemoteNoticeDataSource(ref.watch(remoteDioProvider));
});

final noticeRepositoryImplProvider = Provider<NoticeRepository>((ref) {
  return NoticeRepositoryImpl(
    connectivityChecker: ref.watch(connectivityCheckerProvider),
    readApiMode: () => ref.read(apiModeControllerProvider),
    mockDataSource: ref.watch(mockNoticeDataSourceProvider),
    remoteDataSource: ref.watch(remoteNoticeDataSourceProvider),
  );
});
