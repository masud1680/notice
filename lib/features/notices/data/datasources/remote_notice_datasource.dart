import 'package:dio/dio.dart';

import '../../../../core/network/network_exceptions.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../models/notice_model.dart';
import 'notice_datasource.dart';

class RemoteNoticeDataSource implements NoticeDataSource {
  RemoteNoticeDataSource(this._dio);

  final Dio _dio;

  @override
  Future<NoticeListResult> getNotices({
    NoticeFilter filter = NoticeFilter.all,
    NoticeCategory? category,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: {
          if (filter == NoticeFilter.unread) 'filter': 'unread',
          if (category != null) 'category': category.name,
        },
      );

      final body = response.data ?? <String, dynamic>{};
      final rawData = body['data'];

      List<dynamic> rawList = const [];
      String? rawServerTime;

      if (rawData is List<dynamic>) {
        // Matches live Laravel API response: { "success": true, "data": [ ... ] }
        rawList = rawData;
      } else if (rawData is Map<String, dynamic>) {
        // Also supports nested wrapper: { "success": true, "data": { "notices": [ ... ] } }
        rawList = (rawData['notices'] as List<dynamic>?) ?? const [];
        rawServerTime = rawData['server_time']?.toString();
      }

      final notices = rawList
          .whereType<Map<String, dynamic>>()
          .map((json) => NoticeModel.fromJson(json).toEntity())
          .toList();

      final serverTime = rawServerTime != null
          ? DateTime.tryParse(rawServerTime)
          : null;

      return NoticeListResult(notices: notices, serverTime: serverTime);
    } on DioException catch (error) {
      throw AppException.fromDioException(error);
    } catch (_) {
      throw AppException.loadFailed();
    }
  }

  @override
  Future<void> markAsRead(String noticeId) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$noticeId/read');
    } on DioException catch (error) {
      throw AppException.fromDioException(error, isSaveOperation: true);
    } catch (_) {
      throw AppException.saveFailed();
    }
  }

  @override
  Future<void> markAsUnread(String noticeId) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$noticeId/unread');
    } on DioException catch (error) {
      throw AppException.fromDioException(error, isSaveOperation: true);
    } catch (_) {
      throw AppException.saveFailed();
    }
  }

  @override
  Future<void> markAllAsRead() async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/read-all');
    } on DioException catch (error) {
      throw AppException.fromDioException(error, isSaveOperation: true);
    } catch (_) {
      throw AppException.saveFailed();
    }
  }
}
