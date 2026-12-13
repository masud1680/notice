import 'dart:io';

import 'package:dio/dio.dart';

/// Friendly, localized application exception.
/// Never expose raw technical messages or stack traces in the UI.
class AppException implements Exception {
  const AppException({required this.messageKey, this.isOffline = false});

  final String messageKey;
  final bool isOffline;

  factory AppException.offline() {
    return const AppException(
      messageKey: 'notices.error.offline',
      isOffline: true,
    );
  }

  factory AppException.loadFailed() {
    return const AppException(messageKey: 'notices.error.subtitle');
  }

  factory AppException.saveFailed() {
    return const AppException(messageKey: 'notices.error.save_failed');
  }

  factory AppException.fromDioException(
    DioException error, {
    bool isSaveOperation = false,
  }) {
    if (error.error is AppException) {
      return error.error! as AppException;
    }

    if (error.type == DioExceptionType.connectionError ||
        error.error is SocketException) {
      return AppException.offline();
    }

    if (isSaveOperation) {
      return AppException.saveFailed();
    }

    return AppException.loadFailed();
  }

  @override
  String toString() => 'AppException(messageKey: $messageKey)';
}
