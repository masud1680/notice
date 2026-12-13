// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notices_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoticeFeedbackEvent {

 int get id; NoticeFeedbackType get type; String get messageKey; String? get noticeId; RetryActionType? get retryAction;
/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<NoticeFeedbackEvent> get copyWith => _$NoticeFeedbackEventCopyWithImpl<NoticeFeedbackEvent>(this as NoticeFeedbackEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticeFeedbackEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticeFeedbackEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.messageKey, _this.messageKey) || other.messageKey == _this.messageKey)&&(identical(other.noticeId, _this.noticeId) || other.noticeId == _this.noticeId)&&(identical(other.retryAction, _this.retryAction) || other.retryAction == _this.retryAction));
}


@override
int get hashCode {
  final _this = this as NoticeFeedbackEvent;
  return Object.hash(runtimeType,_this.id,_this.type,_this.messageKey,_this.noticeId,_this.retryAction);
}

@override
String toString() {
  final _this = this as NoticeFeedbackEvent;
  return 'NoticeFeedbackEvent(id: ${_this.id}, type: ${_this.type}, messageKey: ${_this.messageKey}, noticeId: ${_this.noticeId}, retryAction: ${_this.retryAction})';
}


}

/// @nodoc
abstract mixin class $NoticeFeedbackEventCopyWith<$Res>  {
  factory $NoticeFeedbackEventCopyWith(NoticeFeedbackEvent value, $Res Function(NoticeFeedbackEvent) _then) = _$NoticeFeedbackEventCopyWithImpl;
@useResult
$Res call({
 int id, NoticeFeedbackType type, String messageKey, String? noticeId, RetryActionType? retryAction
});




}
/// @nodoc
class _$NoticeFeedbackEventCopyWithImpl<$Res>
    implements $NoticeFeedbackEventCopyWith<$Res> {
  _$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final NoticeFeedbackEvent _self;
  final $Res Function(NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? messageKey = null,Object? noticeId = freezed,Object? retryAction = freezed,}) {
  return _then(NoticeFeedbackEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackType,messageKey: null == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,retryAction: freezed == retryAction ? _self.retryAction : retryAction // ignore: cast_nullable_to_non_nullable
as RetryActionType?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoticeFeedbackEvent].
extension NoticeFeedbackEventPatterns on NoticeFeedbackEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticeFeedbackEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticeFeedbackEvent value)  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticeFeedbackEvent value)?  $default,){
final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  NoticeFeedbackType type,  String messageKey,  String? noticeId,  RetryActionType? retryAction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that.id,_that.type,_that.messageKey,_that.noticeId,_that.retryAction);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  NoticeFeedbackType type,  String messageKey,  String? noticeId,  RetryActionType? retryAction)  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent():
return $default(_that.id,_that.type,_that.messageKey,_that.noticeId,_that.retryAction);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  NoticeFeedbackType type,  String messageKey,  String? noticeId,  RetryActionType? retryAction)?  $default,) {final _that = this;
switch (_that) {
case _NoticeFeedbackEvent() when $default != null:
return $default(_that.id,_that.type,_that.messageKey,_that.noticeId,_that.retryAction);case _:
  return null;

}
}

}

/// @nodoc


class _NoticeFeedbackEvent implements NoticeFeedbackEvent {
  const _NoticeFeedbackEvent({required this.id, required this.type, required this.messageKey, this.noticeId, this.retryAction});
  

@override final  int id;
@override final  NoticeFeedbackType type;
@override final  String messageKey;
@override final  String? noticeId;
@override final  RetryActionType? retryAction;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticeFeedbackEventCopyWith<_NoticeFeedbackEvent> get copyWith => __$NoticeFeedbackEventCopyWithImpl<_NoticeFeedbackEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticeFeedbackEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.messageKey, messageKey) || other.messageKey == messageKey)&&(identical(other.noticeId, noticeId) || other.noticeId == noticeId)&&(identical(other.retryAction, retryAction) || other.retryAction == retryAction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,messageKey,noticeId,retryAction);
}

@override
String toString() {
    return 'NoticeFeedbackEvent(id: $id, type: $type, messageKey: $messageKey, noticeId: $noticeId, retryAction: $retryAction)';
}


}

/// @nodoc
abstract mixin class _$NoticeFeedbackEventCopyWith<$Res> implements $NoticeFeedbackEventCopyWith<$Res> {
  factory _$NoticeFeedbackEventCopyWith(_NoticeFeedbackEvent value, $Res Function(_NoticeFeedbackEvent) _then) = __$NoticeFeedbackEventCopyWithImpl;
@override @useResult
$Res call({
 int id, NoticeFeedbackType type, String messageKey, String? noticeId, RetryActionType? retryAction
});




}
/// @nodoc
class __$NoticeFeedbackEventCopyWithImpl<$Res>
    implements _$NoticeFeedbackEventCopyWith<$Res> {
  __$NoticeFeedbackEventCopyWithImpl(this._self, this._then);

  final _NoticeFeedbackEvent _self;
  final $Res Function(_NoticeFeedbackEvent) _then;

/// Create a copy of NoticeFeedbackEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? messageKey = null,Object? noticeId = freezed,Object? retryAction = freezed,}) {
  return _then(_NoticeFeedbackEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackType,messageKey: null == messageKey ? _self.messageKey : messageKey // ignore: cast_nullable_to_non_nullable
as String,noticeId: freezed == noticeId ? _self.noticeId : noticeId // ignore: cast_nullable_to_non_nullable
as String?,retryAction: freezed == retryAction ? _self.retryAction : retryAction // ignore: cast_nullable_to_non_nullable
as RetryActionType?,
  ));
}


}

/// @nodoc
mixin _$NoticesState {

 List<Notice> get allNotices; bool get isLoading; String? get errorMessageKey; NoticeFilter get activeFilter; NoticeCategory? get selectedCategory; Set<String> get expandedIds; Set<String> get inFlightIds; bool get isMarkingAll; DateTime? get serverTime; NoticeFeedbackEvent? get feedbackEvent;
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoticesStateCopyWith<NoticesState> get copyWith => _$NoticesStateCopyWithImpl<NoticesState>(this as NoticesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NoticesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoticesState&&const DeepCollectionEquality().equals(other.allNotices, _this.allNotices)&&(identical(other.isLoading, _this.isLoading) || other.isLoading == _this.isLoading)&&(identical(other.errorMessageKey, _this.errorMessageKey) || other.errorMessageKey == _this.errorMessageKey)&&(identical(other.activeFilter, _this.activeFilter) || other.activeFilter == _this.activeFilter)&&(identical(other.selectedCategory, _this.selectedCategory) || other.selectedCategory == _this.selectedCategory)&&const DeepCollectionEquality().equals(other.expandedIds, _this.expandedIds)&&const DeepCollectionEquality().equals(other.inFlightIds, _this.inFlightIds)&&(identical(other.isMarkingAll, _this.isMarkingAll) || other.isMarkingAll == _this.isMarkingAll)&&(identical(other.serverTime, _this.serverTime) || other.serverTime == _this.serverTime)&&(identical(other.feedbackEvent, _this.feedbackEvent) || other.feedbackEvent == _this.feedbackEvent));
}


@override
int get hashCode {
  final _this = this as NoticesState;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.allNotices),_this.isLoading,_this.errorMessageKey,_this.activeFilter,_this.selectedCategory,const DeepCollectionEquality().hash(_this.expandedIds),const DeepCollectionEquality().hash(_this.inFlightIds),_this.isMarkingAll,_this.serverTime,_this.feedbackEvent);
}

@override
String toString() {
  final _this = this as NoticesState;
  return 'NoticesState(allNotices: ${_this.allNotices}, isLoading: ${_this.isLoading}, errorMessageKey: ${_this.errorMessageKey}, activeFilter: ${_this.activeFilter}, selectedCategory: ${_this.selectedCategory}, expandedIds: ${_this.expandedIds}, inFlightIds: ${_this.inFlightIds}, isMarkingAll: ${_this.isMarkingAll}, serverTime: ${_this.serverTime}, feedbackEvent: ${_this.feedbackEvent})';
}


}

/// @nodoc
abstract mixin class $NoticesStateCopyWith<$Res>  {
  factory $NoticesStateCopyWith(NoticesState value, $Res Function(NoticesState) _then) = _$NoticesStateCopyWithImpl;
@useResult
$Res call({
 List<Notice> allNotices, bool isLoading, String? errorMessageKey, NoticeFilter activeFilter, NoticeCategory? selectedCategory, Set<String> expandedIds, Set<String> inFlightIds, bool isMarkingAll, DateTime? serverTime, NoticeFeedbackEvent? feedbackEvent
});


$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;

}
/// @nodoc
class _$NoticesStateCopyWithImpl<$Res>
    implements $NoticesStateCopyWith<$Res> {
  _$NoticesStateCopyWithImpl(this._self, this._then);

  final NoticesState _self;
  final $Res Function(NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allNotices = null,Object? isLoading = null,Object? errorMessageKey = freezed,Object? activeFilter = null,Object? selectedCategory = freezed,Object? expandedIds = null,Object? inFlightIds = null,Object? isMarkingAll = null,Object? serverTime = freezed,Object? feedbackEvent = freezed,}) {
  return _then(NoticesState(
allNotices: null == allNotices ? _self.allNotices : allNotices // ignore: cast_nullable_to_non_nullable
as List<Notice>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessageKey: freezed == errorMessageKey ? _self.errorMessageKey : errorMessageKey // ignore: cast_nullable_to_non_nullable
as String?,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedIds: null == expandedIds ? _self.expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightIds: null == inFlightIds ? _self.inFlightIds : inFlightIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,serverTime: freezed == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime?,feedbackEvent: freezed == feedbackEvent ? _self.feedbackEvent : feedbackEvent // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}
/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_self.feedbackEvent == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedbackEvent!, (value) {
    return _then(_self.copyWith(feedbackEvent: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoticesState].
extension NoticesStatePatterns on NoticesState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoticesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoticesState value)  $default,){
final _that = this;
switch (_that) {
case _NoticesState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoticesState value)?  $default,){
final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Notice> allNotices,  bool isLoading,  String? errorMessageKey,  NoticeFilter activeFilter,  NoticeCategory? selectedCategory,  Set<String> expandedIds,  Set<String> inFlightIds,  bool isMarkingAll,  DateTime? serverTime,  NoticeFeedbackEvent? feedbackEvent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.allNotices,_that.isLoading,_that.errorMessageKey,_that.activeFilter,_that.selectedCategory,_that.expandedIds,_that.inFlightIds,_that.isMarkingAll,_that.serverTime,_that.feedbackEvent);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Notice> allNotices,  bool isLoading,  String? errorMessageKey,  NoticeFilter activeFilter,  NoticeCategory? selectedCategory,  Set<String> expandedIds,  Set<String> inFlightIds,  bool isMarkingAll,  DateTime? serverTime,  NoticeFeedbackEvent? feedbackEvent)  $default,) {final _that = this;
switch (_that) {
case _NoticesState():
return $default(_that.allNotices,_that.isLoading,_that.errorMessageKey,_that.activeFilter,_that.selectedCategory,_that.expandedIds,_that.inFlightIds,_that.isMarkingAll,_that.serverTime,_that.feedbackEvent);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Notice> allNotices,  bool isLoading,  String? errorMessageKey,  NoticeFilter activeFilter,  NoticeCategory? selectedCategory,  Set<String> expandedIds,  Set<String> inFlightIds,  bool isMarkingAll,  DateTime? serverTime,  NoticeFeedbackEvent? feedbackEvent)?  $default,) {final _that = this;
switch (_that) {
case _NoticesState() when $default != null:
return $default(_that.allNotices,_that.isLoading,_that.errorMessageKey,_that.activeFilter,_that.selectedCategory,_that.expandedIds,_that.inFlightIds,_that.isMarkingAll,_that.serverTime,_that.feedbackEvent);case _:
  return null;

}
}

}

/// @nodoc


class _NoticesState extends NoticesState {
  const _NoticesState({ List<Notice> allNotices = const <Notice>[], this.isLoading = true, this.errorMessageKey, this.activeFilter = NoticeFilter.all, this.selectedCategory,  Set<String> expandedIds = const <String>{},  Set<String> inFlightIds = const <String>{}, this.isMarkingAll = false, this.serverTime, this.feedbackEvent}): _allNotices = allNotices,_expandedIds = expandedIds,_inFlightIds = inFlightIds,super._();
  

 final  List<Notice> _allNotices;
@override@JsonKey() List<Notice> get allNotices {
  if (_allNotices is EqualUnmodifiableListView) return _allNotices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allNotices);
}

@override@JsonKey() final  bool isLoading;
@override final  String? errorMessageKey;
@override@JsonKey() final  NoticeFilter activeFilter;
@override final  NoticeCategory? selectedCategory;
 final  Set<String> _expandedIds;
@override@JsonKey() Set<String> get expandedIds {
  if (_expandedIds is EqualUnmodifiableSetView) return _expandedIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_expandedIds);
}

 final  Set<String> _inFlightIds;
@override@JsonKey() Set<String> get inFlightIds {
  if (_inFlightIds is EqualUnmodifiableSetView) return _inFlightIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_inFlightIds);
}

@override@JsonKey() final  bool isMarkingAll;
@override final  DateTime? serverTime;
@override final  NoticeFeedbackEvent? feedbackEvent;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoticesStateCopyWith<_NoticesState> get copyWith => __$NoticesStateCopyWithImpl<_NoticesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoticesState&&const DeepCollectionEquality().equals(other.allNotices, _allNotices)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessageKey, errorMessageKey) || other.errorMessageKey == errorMessageKey)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&(identical(other.selectedCategory, selectedCategory) || other.selectedCategory == selectedCategory)&&const DeepCollectionEquality().equals(other.expandedIds, _expandedIds)&&const DeepCollectionEquality().equals(other.inFlightIds, _inFlightIds)&&(identical(other.isMarkingAll, isMarkingAll) || other.isMarkingAll == isMarkingAll)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.feedbackEvent, feedbackEvent) || other.feedbackEvent == feedbackEvent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_allNotices),isLoading,errorMessageKey,activeFilter,selectedCategory,const DeepCollectionEquality().hash(_expandedIds),const DeepCollectionEquality().hash(_inFlightIds),isMarkingAll,serverTime,feedbackEvent);
}

@override
String toString() {
    return 'NoticesState(allNotices: $allNotices, isLoading: $isLoading, errorMessageKey: $errorMessageKey, activeFilter: $activeFilter, selectedCategory: $selectedCategory, expandedIds: $expandedIds, inFlightIds: $inFlightIds, isMarkingAll: $isMarkingAll, serverTime: $serverTime, feedbackEvent: $feedbackEvent)';
}


}

/// @nodoc
abstract mixin class _$NoticesStateCopyWith<$Res> implements $NoticesStateCopyWith<$Res> {
  factory _$NoticesStateCopyWith(_NoticesState value, $Res Function(_NoticesState) _then) = __$NoticesStateCopyWithImpl;
@override @useResult
$Res call({
 List<Notice> allNotices, bool isLoading, String? errorMessageKey, NoticeFilter activeFilter, NoticeCategory? selectedCategory, Set<String> expandedIds, Set<String> inFlightIds, bool isMarkingAll, DateTime? serverTime, NoticeFeedbackEvent? feedbackEvent
});


@override $NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent;

}
/// @nodoc
class __$NoticesStateCopyWithImpl<$Res>
    implements _$NoticesStateCopyWith<$Res> {
  __$NoticesStateCopyWithImpl(this._self, this._then);

  final _NoticesState _self;
  final $Res Function(_NoticesState) _then;

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allNotices = null,Object? isLoading = null,Object? errorMessageKey = freezed,Object? activeFilter = null,Object? selectedCategory = freezed,Object? expandedIds = null,Object? inFlightIds = null,Object? isMarkingAll = null,Object? serverTime = freezed,Object? feedbackEvent = freezed,}) {
  return _then(_NoticesState(
allNotices: null == allNotices ? _self._allNotices : allNotices // ignore: cast_nullable_to_non_nullable
as List<Notice>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessageKey: freezed == errorMessageKey ? _self.errorMessageKey : errorMessageKey // ignore: cast_nullable_to_non_nullable
as String?,activeFilter: null == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as NoticeFilter,selectedCategory: freezed == selectedCategory ? _self.selectedCategory : selectedCategory // ignore: cast_nullable_to_non_nullable
as NoticeCategory?,expandedIds: null == expandedIds ? _self._expandedIds : expandedIds // ignore: cast_nullable_to_non_nullable
as Set<String>,inFlightIds: null == inFlightIds ? _self._inFlightIds : inFlightIds // ignore: cast_nullable_to_non_nullable
as Set<String>,isMarkingAll: null == isMarkingAll ? _self.isMarkingAll : isMarkingAll // ignore: cast_nullable_to_non_nullable
as bool,serverTime: freezed == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime?,feedbackEvent: freezed == feedbackEvent ? _self.feedbackEvent : feedbackEvent // ignore: cast_nullable_to_non_nullable
as NoticeFeedbackEvent?,
  ));
}

/// Create a copy of NoticesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoticeFeedbackEventCopyWith<$Res>? get feedbackEvent {
    if (_self.feedbackEvent == null) {
    return null;
  }

  return $NoticeFeedbackEventCopyWith<$Res>(_self.feedbackEvent!, (value) {
    return _then(_self.copyWith(feedbackEvent: value));
  });
}
}

// dart format on
