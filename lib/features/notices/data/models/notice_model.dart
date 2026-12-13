import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';

part 'notice_model.freezed.dart';
part 'notice_model.g.dart';

String _idFromJson(Object? value) => value?.toString() ?? '';

@freezed
abstract class NoticeModel with _$NoticeModel {
  const NoticeModel._();

  const factory NoticeModel({
    @JsonKey(fromJson: _idFromJson) required String id,
    String? code,
    required String category,
    @JsonKey(name: 'title_en') required String titleEn,
    @JsonKey(name: 'title_bn') required String titleBn,
    @JsonKey(name: 'body_en') required String bodyEn,
    @JsonKey(name: 'body_bn') required String bodyBn,
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
    @JsonKey(name: 'published_at') required String publishedAt,
    @JsonKey(name: 'is_read') @Default(false) bool isRead,
  }) = _NoticeModel;

  factory NoticeModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeModelFromJson(json);

  Notice toEntity() {
    // Laravel API uses numeric `id` plus string `code` (e.g. "n_001"),
    // while Mock JSON uses `id: "n_001"`. Prefer `code` when available.
    final resolvedId = (code != null && code!.isNotEmpty) ? code! : id;
    return Notice(
      id: resolvedId,
      category: NoticeCategory.fromRaw(category),
      titleEn: titleEn,
      titleBn: titleBn,
      bodyEn: bodyEn,
      bodyBn: bodyBn,
      attachmentUrl: attachmentUrl,
      publishedAt: publishedAt,
      isRead: isRead,
    );
  }
}
