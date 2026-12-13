import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:shared_preferences/shared_preferences.dart';

import 'mock_debug_config.dart';

/// Custom Dio [HttpClientAdapter] that simulates a real backend using
/// `assets/data/notices.json`, persists read flags in [SharedPreferences],
/// and enforces a 5-second delay on `GET /notices` to showcase skeleton loading.
class MockNoticeDioAdapter implements HttpClientAdapter {
  MockNoticeDioAdapter({
    required SharedPreferences preferences,
    required MockDebugNotifier debugConfig,
    Duration loadDelay = const Duration(seconds: 5),
    Duration saveDelay = const Duration(milliseconds: 500),
  }) : _preferences = preferences,
       _debugConfig = debugConfig,
       _loadDelay = loadDelay,
       _saveDelay = saveDelay {
    _loadPersistedOverrides();
  }

  static const String _assetPath = 'assets/data/notices.json';

  final SharedPreferences _preferences;
  final MockDebugNotifier _debugConfig;
  final Duration _loadDelay;
  final Duration _saveDelay;

  final Map<String, bool> _readOverrides = {};

  void _loadPersistedOverrides() {
    final rawJson = _preferences.getString(
      MockDebugNotifier.mockReadOverridesKey,
    );
    if (rawJson == null || rawJson.isEmpty) {
      return;
    }
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is Map<String, dynamic>) {
        decoded.forEach((key, value) {
          if (value is bool) {
            _readOverrides[key] = value;
          }
        });
      }
    } catch (_) {
      // Ignore malformed cache entries and start clean.
    }
  }

  Future<void> _saveOverrides() async {
    await _preferences.setString(
      MockDebugNotifier.mockReadOverridesKey,
      jsonEncode(_readOverrides),
    );
  }

  void clearInMemoryOverrides() {
    _readOverrides.clear();
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final method = options.method.toUpperCase();
    final path = options.uri.path;

    if (method == 'GET' && path.endsWith('/notices')) {
      return _handleGetNotices(options.queryParameters);
    }

    if (method == 'POST' && path.endsWith('/notices/read-all')) {
      return _handleReadAll();
    }

    final readMatch = RegExp(r'/notices/([^/]+)/read$').firstMatch(path);
    if (method == 'POST' && readMatch != null) {
      return _handleSetReadState(readMatch.group(1)!, isRead: true);
    }

    final unreadMatch = RegExp(r'/notices/([^/]+)/unread$').firstMatch(path);
    if (method == 'POST' && unreadMatch != null) {
      return _handleSetReadState(unreadMatch.group(1)!, isRead: false);
    }

    return _jsonResponse(
      statusCode: 404,
      body: {'message': 'Mock endpoint not found'},
    );
  }

  Future<ResponseBody> _handleGetNotices(
    Map<String, dynamic> queryParameters,
  ) async {
    // 5-second simulated delay so skeleton loading cards are clearly observable.
    await Future<void>.delayed(_loadDelay);

    if (_debugConfig.consumeFailNextLoad()) {
      return _jsonResponse(
        statusCode: 500,
        body: {'message': 'Simulated load failure'},
      );
    }

    if (_debugConfig.consumeEmptyNextLoad()) {
      return _jsonResponse(
        statusCode: 200,
        body: {
          'server_time': DateTime.now().toIso8601String(),
          'notices': <Map<String, dynamic>>[],
        },
      );
    }

    final rawAsset = await rootBundle.loadString(_assetPath);
    final decoded = jsonDecode(rawAsset) as Map<String, dynamic>;
    final rawNotices = (decoded['notices'] as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();

    final filter = queryParameters['filter']?.toString();
    final category = queryParameters['category']?.toString();

    final notices = rawNotices
        .map((item) {
          final id = item['id'].toString();
          final overriddenRead = _readOverrides[id];
          return {...item, 'is_read': ?overriddenRead};
        })
        .where((item) {
          if (filter == 'unread' && item['is_read'] == true) {
            return false;
          }
          if (category != null &&
              category.isNotEmpty &&
              item['category']?.toString() != category) {
            return false;
          }
          return true;
        })
        .toList();

    return _jsonResponse(
      statusCode: 200,
      body: {
        'server_time': DateTime.now().toIso8601String(),
        'notices': notices,
      },
    );
  }

  Future<ResponseBody> _handleSetReadState(
    String noticeId, {
    required bool isRead,
  }) async {
    await Future<void>.delayed(_saveDelay);

    if (_debugConfig.consumeFailNextSave()) {
      return _jsonResponse(
        statusCode: 500,
        body: {'message': 'Simulated save failure'},
      );
    }

    _readOverrides[noticeId] = isRead;
    await _saveOverrides();

    return _jsonResponse(
      statusCode: 200,
      body: {'id': noticeId, 'is_read': isRead},
    );
  }

  Future<ResponseBody> _handleReadAll() async {
    await Future<void>.delayed(_saveDelay);

    if (_debugConfig.consumeFailNextSave()) {
      return _jsonResponse(
        statusCode: 500,
        body: {'message': 'Simulated save failure'},
      );
    }

    final rawAsset = await rootBundle.loadString(_assetPath);
    final decoded = jsonDecode(rawAsset) as Map<String, dynamic>;
    final rawNotices = (decoded['notices'] as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();

    var updatedCount = 0;
    for (final item in rawNotices) {
      final id = item['id'].toString();
      final currentRead = _readOverrides[id] ?? (item['is_read'] == true);
      if (!currentRead) {
        updatedCount++;
      }
      _readOverrides[id] = true;
    }

    await _saveOverrides();

    return _jsonResponse(statusCode: 200, body: {'updated': updatedCount});
  }

  ResponseBody _jsonResponse({
    required int statusCode,
    required Map<String, dynamic> body,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
