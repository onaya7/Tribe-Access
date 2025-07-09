// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$HomeEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String page, String limit) getEventWithLimit,
    required TResult Function(DateTime startDate, DateTime endDate) getEventWithDates,
    required TResult Function(String tag) getEventWithTag,
    required TResult Function(String search, String page, String limit) getEventWithSearch,
    required TResult Function(String id) getEventById,
    required TResult Function(int page) getNotifications,
    required TResult Function() getMoreNotifications,
    required TResult Function() getNotificationCount,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String page, String limit)? getEventWithLimit,
    TResult? Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult? Function(String tag)? getEventWithTag,
    TResult? Function(String search, String page, String limit)? getEventWithSearch,
    TResult? Function(String id)? getEventById,
    TResult? Function(int page)? getNotifications,
    TResult? Function()? getMoreNotifications,
    TResult? Function()? getNotificationCount,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String page, String limit)? getEventWithLimit,
    TResult Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult Function(String tag)? getEventWithTag,
    TResult Function(String search, String page, String limit)? getEventWithSearch,
    TResult Function(String id)? getEventById,
    TResult Function(int page)? getNotifications,
    TResult Function()? getMoreNotifications,
    TResult Function()? getNotificationCount,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetEventWithLimitEvent value) getEventWithLimit,
    required TResult Function(GetEventWithDatesEvent value) getEventWithDates,
    required TResult Function(GetEventWithTagEvent value) getEventWithTag,
    required TResult Function(GetEventWithSearchEvent value) getEventWithSearch,
    required TResult Function(GetEventByIdEvent value) getEventById,
    required TResult Function(GetNotificationsEvent value) getNotifications,
    required TResult Function(GetMoreNotificationsEvent value) getMoreNotifications,
    required TResult Function(GetNotificationCountEvent value) getNotificationCount,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult? Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult? Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult? Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult? Function(GetEventByIdEvent value)? getEventById,
    TResult? Function(GetNotificationsEvent value)? getNotifications,
    TResult? Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult? Function(GetNotificationCountEvent value)? getNotificationCount,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult Function(GetEventByIdEvent value)? getEventById,
    TResult Function(GetNotificationsEvent value)? getNotifications,
    TResult Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult Function(GetNotificationCountEvent value)? getNotificationCount,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeEventCopyWith<$Res> {
  factory $HomeEventCopyWith(HomeEvent value, $Res Function(HomeEvent) then) = _$HomeEventCopyWithImpl<$Res, HomeEvent>;
}

/// @nodoc
class _$HomeEventCopyWithImpl<$Res, $Val extends HomeEvent> implements $HomeEventCopyWith<$Res> {
  _$HomeEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$GetEventWithLimitEventImplCopyWith<$Res> {
  factory _$$GetEventWithLimitEventImplCopyWith(
          _$GetEventWithLimitEventImpl value, $Res Function(_$GetEventWithLimitEventImpl) then) =
      __$$GetEventWithLimitEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String page, String limit});
}

/// @nodoc
class __$$GetEventWithLimitEventImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$GetEventWithLimitEventImpl>
    implements _$$GetEventWithLimitEventImplCopyWith<$Res> {
  __$$GetEventWithLimitEventImplCopyWithImpl(
      _$GetEventWithLimitEventImpl _value, $Res Function(_$GetEventWithLimitEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? limit = null,
  }) {
    return _then(_$GetEventWithLimitEventImpl(
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as String,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetEventWithLimitEventImpl implements GetEventWithLimitEvent {
  const _$GetEventWithLimitEventImpl({required this.page, required this.limit});

  @override
  final String page;
  @override
  final String limit;

  @override
  String toString() {
    return 'HomeEvent.getEventWithLimit(page: $page, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetEventWithLimitEventImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, limit);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetEventWithLimitEventImplCopyWith<_$GetEventWithLimitEventImpl> get copyWith =>
      __$$GetEventWithLimitEventImplCopyWithImpl<_$GetEventWithLimitEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String page, String limit) getEventWithLimit,
    required TResult Function(DateTime startDate, DateTime endDate) getEventWithDates,
    required TResult Function(String tag) getEventWithTag,
    required TResult Function(String search, String page, String limit) getEventWithSearch,
    required TResult Function(String id) getEventById,
    required TResult Function(int page) getNotifications,
    required TResult Function() getMoreNotifications,
    required TResult Function() getNotificationCount,
  }) {
    return getEventWithLimit(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String page, String limit)? getEventWithLimit,
    TResult? Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult? Function(String tag)? getEventWithTag,
    TResult? Function(String search, String page, String limit)? getEventWithSearch,
    TResult? Function(String id)? getEventById,
    TResult? Function(int page)? getNotifications,
    TResult? Function()? getMoreNotifications,
    TResult? Function()? getNotificationCount,
  }) {
    return getEventWithLimit?.call(page, limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String page, String limit)? getEventWithLimit,
    TResult Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult Function(String tag)? getEventWithTag,
    TResult Function(String search, String page, String limit)? getEventWithSearch,
    TResult Function(String id)? getEventById,
    TResult Function(int page)? getNotifications,
    TResult Function()? getMoreNotifications,
    TResult Function()? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getEventWithLimit != null) {
      return getEventWithLimit(page, limit);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetEventWithLimitEvent value) getEventWithLimit,
    required TResult Function(GetEventWithDatesEvent value) getEventWithDates,
    required TResult Function(GetEventWithTagEvent value) getEventWithTag,
    required TResult Function(GetEventWithSearchEvent value) getEventWithSearch,
    required TResult Function(GetEventByIdEvent value) getEventById,
    required TResult Function(GetNotificationsEvent value) getNotifications,
    required TResult Function(GetMoreNotificationsEvent value) getMoreNotifications,
    required TResult Function(GetNotificationCountEvent value) getNotificationCount,
  }) {
    return getEventWithLimit(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult? Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult? Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult? Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult? Function(GetEventByIdEvent value)? getEventById,
    TResult? Function(GetNotificationsEvent value)? getNotifications,
    TResult? Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult? Function(GetNotificationCountEvent value)? getNotificationCount,
  }) {
    return getEventWithLimit?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult Function(GetEventByIdEvent value)? getEventById,
    TResult Function(GetNotificationsEvent value)? getNotifications,
    TResult Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult Function(GetNotificationCountEvent value)? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getEventWithLimit != null) {
      return getEventWithLimit(this);
    }
    return orElse();
  }
}

abstract class GetEventWithLimitEvent implements HomeEvent {
  const factory GetEventWithLimitEvent({required final String page, required final String limit}) =
      _$GetEventWithLimitEventImpl;

  String get page;
  String get limit;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetEventWithLimitEventImplCopyWith<_$GetEventWithLimitEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetEventWithDatesEventImplCopyWith<$Res> {
  factory _$$GetEventWithDatesEventImplCopyWith(
          _$GetEventWithDatesEventImpl value, $Res Function(_$GetEventWithDatesEventImpl) then) =
      __$$GetEventWithDatesEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({DateTime startDate, DateTime endDate});
}

/// @nodoc
class __$$GetEventWithDatesEventImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$GetEventWithDatesEventImpl>
    implements _$$GetEventWithDatesEventImplCopyWith<$Res> {
  __$$GetEventWithDatesEventImplCopyWithImpl(
      _$GetEventWithDatesEventImpl _value, $Res Function(_$GetEventWithDatesEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startDate = null,
    Object? endDate = null,
  }) {
    return _then(_$GetEventWithDatesEventImpl(
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

class _$GetEventWithDatesEventImpl implements GetEventWithDatesEvent {
  const _$GetEventWithDatesEventImpl({required this.startDate, required this.endDate});

  @override
  final DateTime startDate;
  @override
  final DateTime endDate;

  @override
  String toString() {
    return 'HomeEvent.getEventWithDates(startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetEventWithDatesEventImpl &&
            (identical(other.startDate, startDate) || other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @override
  int get hashCode => Object.hash(runtimeType, startDate, endDate);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetEventWithDatesEventImplCopyWith<_$GetEventWithDatesEventImpl> get copyWith =>
      __$$GetEventWithDatesEventImplCopyWithImpl<_$GetEventWithDatesEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String page, String limit) getEventWithLimit,
    required TResult Function(DateTime startDate, DateTime endDate) getEventWithDates,
    required TResult Function(String tag) getEventWithTag,
    required TResult Function(String search, String page, String limit) getEventWithSearch,
    required TResult Function(String id) getEventById,
    required TResult Function(int page) getNotifications,
    required TResult Function() getMoreNotifications,
    required TResult Function() getNotificationCount,
  }) {
    return getEventWithDates(startDate, endDate);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String page, String limit)? getEventWithLimit,
    TResult? Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult? Function(String tag)? getEventWithTag,
    TResult? Function(String search, String page, String limit)? getEventWithSearch,
    TResult? Function(String id)? getEventById,
    TResult? Function(int page)? getNotifications,
    TResult? Function()? getMoreNotifications,
    TResult? Function()? getNotificationCount,
  }) {
    return getEventWithDates?.call(startDate, endDate);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String page, String limit)? getEventWithLimit,
    TResult Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult Function(String tag)? getEventWithTag,
    TResult Function(String search, String page, String limit)? getEventWithSearch,
    TResult Function(String id)? getEventById,
    TResult Function(int page)? getNotifications,
    TResult Function()? getMoreNotifications,
    TResult Function()? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getEventWithDates != null) {
      return getEventWithDates(startDate, endDate);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetEventWithLimitEvent value) getEventWithLimit,
    required TResult Function(GetEventWithDatesEvent value) getEventWithDates,
    required TResult Function(GetEventWithTagEvent value) getEventWithTag,
    required TResult Function(GetEventWithSearchEvent value) getEventWithSearch,
    required TResult Function(GetEventByIdEvent value) getEventById,
    required TResult Function(GetNotificationsEvent value) getNotifications,
    required TResult Function(GetMoreNotificationsEvent value) getMoreNotifications,
    required TResult Function(GetNotificationCountEvent value) getNotificationCount,
  }) {
    return getEventWithDates(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult? Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult? Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult? Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult? Function(GetEventByIdEvent value)? getEventById,
    TResult? Function(GetNotificationsEvent value)? getNotifications,
    TResult? Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult? Function(GetNotificationCountEvent value)? getNotificationCount,
  }) {
    return getEventWithDates?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult Function(GetEventByIdEvent value)? getEventById,
    TResult Function(GetNotificationsEvent value)? getNotifications,
    TResult Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult Function(GetNotificationCountEvent value)? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getEventWithDates != null) {
      return getEventWithDates(this);
    }
    return orElse();
  }
}

abstract class GetEventWithDatesEvent implements HomeEvent {
  const factory GetEventWithDatesEvent({required final DateTime startDate, required final DateTime endDate}) =
      _$GetEventWithDatesEventImpl;

  DateTime get startDate;
  DateTime get endDate;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetEventWithDatesEventImplCopyWith<_$GetEventWithDatesEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetEventWithTagEventImplCopyWith<$Res> {
  factory _$$GetEventWithTagEventImplCopyWith(
          _$GetEventWithTagEventImpl value, $Res Function(_$GetEventWithTagEventImpl) then) =
      __$$GetEventWithTagEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String tag});
}

/// @nodoc
class __$$GetEventWithTagEventImplCopyWithImpl<$Res> extends _$HomeEventCopyWithImpl<$Res, _$GetEventWithTagEventImpl>
    implements _$$GetEventWithTagEventImplCopyWith<$Res> {
  __$$GetEventWithTagEventImplCopyWithImpl(
      _$GetEventWithTagEventImpl _value, $Res Function(_$GetEventWithTagEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tag = null,
  }) {
    return _then(_$GetEventWithTagEventImpl(
      tag: null == tag
          ? _value.tag
          : tag // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetEventWithTagEventImpl implements GetEventWithTagEvent {
  const _$GetEventWithTagEventImpl({required this.tag});

  @override
  final String tag;

  @override
  String toString() {
    return 'HomeEvent.getEventWithTag(tag: $tag)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetEventWithTagEventImpl &&
            (identical(other.tag, tag) || other.tag == tag));
  }

  @override
  int get hashCode => Object.hash(runtimeType, tag);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetEventWithTagEventImplCopyWith<_$GetEventWithTagEventImpl> get copyWith =>
      __$$GetEventWithTagEventImplCopyWithImpl<_$GetEventWithTagEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String page, String limit) getEventWithLimit,
    required TResult Function(DateTime startDate, DateTime endDate) getEventWithDates,
    required TResult Function(String tag) getEventWithTag,
    required TResult Function(String search, String page, String limit) getEventWithSearch,
    required TResult Function(String id) getEventById,
    required TResult Function(int page) getNotifications,
    required TResult Function() getMoreNotifications,
    required TResult Function() getNotificationCount,
  }) {
    return getEventWithTag(tag);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String page, String limit)? getEventWithLimit,
    TResult? Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult? Function(String tag)? getEventWithTag,
    TResult? Function(String search, String page, String limit)? getEventWithSearch,
    TResult? Function(String id)? getEventById,
    TResult? Function(int page)? getNotifications,
    TResult? Function()? getMoreNotifications,
    TResult? Function()? getNotificationCount,
  }) {
    return getEventWithTag?.call(tag);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String page, String limit)? getEventWithLimit,
    TResult Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult Function(String tag)? getEventWithTag,
    TResult Function(String search, String page, String limit)? getEventWithSearch,
    TResult Function(String id)? getEventById,
    TResult Function(int page)? getNotifications,
    TResult Function()? getMoreNotifications,
    TResult Function()? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getEventWithTag != null) {
      return getEventWithTag(tag);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetEventWithLimitEvent value) getEventWithLimit,
    required TResult Function(GetEventWithDatesEvent value) getEventWithDates,
    required TResult Function(GetEventWithTagEvent value) getEventWithTag,
    required TResult Function(GetEventWithSearchEvent value) getEventWithSearch,
    required TResult Function(GetEventByIdEvent value) getEventById,
    required TResult Function(GetNotificationsEvent value) getNotifications,
    required TResult Function(GetMoreNotificationsEvent value) getMoreNotifications,
    required TResult Function(GetNotificationCountEvent value) getNotificationCount,
  }) {
    return getEventWithTag(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult? Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult? Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult? Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult? Function(GetEventByIdEvent value)? getEventById,
    TResult? Function(GetNotificationsEvent value)? getNotifications,
    TResult? Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult? Function(GetNotificationCountEvent value)? getNotificationCount,
  }) {
    return getEventWithTag?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult Function(GetEventByIdEvent value)? getEventById,
    TResult Function(GetNotificationsEvent value)? getNotifications,
    TResult Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult Function(GetNotificationCountEvent value)? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getEventWithTag != null) {
      return getEventWithTag(this);
    }
    return orElse();
  }
}

abstract class GetEventWithTagEvent implements HomeEvent {
  const factory GetEventWithTagEvent({required final String tag}) = _$GetEventWithTagEventImpl;

  String get tag;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetEventWithTagEventImplCopyWith<_$GetEventWithTagEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetEventWithSearchEventImplCopyWith<$Res> {
  factory _$$GetEventWithSearchEventImplCopyWith(
          _$GetEventWithSearchEventImpl value, $Res Function(_$GetEventWithSearchEventImpl) then) =
      __$$GetEventWithSearchEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String search, String page, String limit});
}

/// @nodoc
class __$$GetEventWithSearchEventImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$GetEventWithSearchEventImpl>
    implements _$$GetEventWithSearchEventImplCopyWith<$Res> {
  __$$GetEventWithSearchEventImplCopyWithImpl(
      _$GetEventWithSearchEventImpl _value, $Res Function(_$GetEventWithSearchEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? search = null,
    Object? page = null,
    Object? limit = null,
  }) {
    return _then(_$GetEventWithSearchEventImpl(
      search: null == search
          ? _value.search
          : search // ignore: cast_nullable_to_non_nullable
              as String,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as String,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetEventWithSearchEventImpl implements GetEventWithSearchEvent {
  const _$GetEventWithSearchEventImpl({required this.search, required this.page, required this.limit});

  @override
  final String search;
  @override
  final String page;
  @override
  final String limit;

  @override
  String toString() {
    return 'HomeEvent.getEventWithSearch(search: $search, page: $page, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetEventWithSearchEventImpl &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, search, page, limit);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetEventWithSearchEventImplCopyWith<_$GetEventWithSearchEventImpl> get copyWith =>
      __$$GetEventWithSearchEventImplCopyWithImpl<_$GetEventWithSearchEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String page, String limit) getEventWithLimit,
    required TResult Function(DateTime startDate, DateTime endDate) getEventWithDates,
    required TResult Function(String tag) getEventWithTag,
    required TResult Function(String search, String page, String limit) getEventWithSearch,
    required TResult Function(String id) getEventById,
    required TResult Function(int page) getNotifications,
    required TResult Function() getMoreNotifications,
    required TResult Function() getNotificationCount,
  }) {
    return getEventWithSearch(search, page, limit);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String page, String limit)? getEventWithLimit,
    TResult? Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult? Function(String tag)? getEventWithTag,
    TResult? Function(String search, String page, String limit)? getEventWithSearch,
    TResult? Function(String id)? getEventById,
    TResult? Function(int page)? getNotifications,
    TResult? Function()? getMoreNotifications,
    TResult? Function()? getNotificationCount,
  }) {
    return getEventWithSearch?.call(search, page, limit);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String page, String limit)? getEventWithLimit,
    TResult Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult Function(String tag)? getEventWithTag,
    TResult Function(String search, String page, String limit)? getEventWithSearch,
    TResult Function(String id)? getEventById,
    TResult Function(int page)? getNotifications,
    TResult Function()? getMoreNotifications,
    TResult Function()? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getEventWithSearch != null) {
      return getEventWithSearch(search, page, limit);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetEventWithLimitEvent value) getEventWithLimit,
    required TResult Function(GetEventWithDatesEvent value) getEventWithDates,
    required TResult Function(GetEventWithTagEvent value) getEventWithTag,
    required TResult Function(GetEventWithSearchEvent value) getEventWithSearch,
    required TResult Function(GetEventByIdEvent value) getEventById,
    required TResult Function(GetNotificationsEvent value) getNotifications,
    required TResult Function(GetMoreNotificationsEvent value) getMoreNotifications,
    required TResult Function(GetNotificationCountEvent value) getNotificationCount,
  }) {
    return getEventWithSearch(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult? Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult? Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult? Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult? Function(GetEventByIdEvent value)? getEventById,
    TResult? Function(GetNotificationsEvent value)? getNotifications,
    TResult? Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult? Function(GetNotificationCountEvent value)? getNotificationCount,
  }) {
    return getEventWithSearch?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult Function(GetEventByIdEvent value)? getEventById,
    TResult Function(GetNotificationsEvent value)? getNotifications,
    TResult Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult Function(GetNotificationCountEvent value)? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getEventWithSearch != null) {
      return getEventWithSearch(this);
    }
    return orElse();
  }
}

abstract class GetEventWithSearchEvent implements HomeEvent {
  const factory GetEventWithSearchEvent(
      {required final String search,
      required final String page,
      required final String limit}) = _$GetEventWithSearchEventImpl;

  String get search;
  String get page;
  String get limit;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetEventWithSearchEventImplCopyWith<_$GetEventWithSearchEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetEventByIdEventImplCopyWith<$Res> {
  factory _$$GetEventByIdEventImplCopyWith(_$GetEventByIdEventImpl value, $Res Function(_$GetEventByIdEventImpl) then) =
      __$$GetEventByIdEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$GetEventByIdEventImplCopyWithImpl<$Res> extends _$HomeEventCopyWithImpl<$Res, _$GetEventByIdEventImpl>
    implements _$$GetEventByIdEventImplCopyWith<$Res> {
  __$$GetEventByIdEventImplCopyWithImpl(_$GetEventByIdEventImpl _value, $Res Function(_$GetEventByIdEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$GetEventByIdEventImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetEventByIdEventImpl implements GetEventByIdEvent {
  const _$GetEventByIdEventImpl({required this.id});

  @override
  final String id;

  @override
  String toString() {
    return 'HomeEvent.getEventById(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetEventByIdEventImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetEventByIdEventImplCopyWith<_$GetEventByIdEventImpl> get copyWith =>
      __$$GetEventByIdEventImplCopyWithImpl<_$GetEventByIdEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String page, String limit) getEventWithLimit,
    required TResult Function(DateTime startDate, DateTime endDate) getEventWithDates,
    required TResult Function(String tag) getEventWithTag,
    required TResult Function(String search, String page, String limit) getEventWithSearch,
    required TResult Function(String id) getEventById,
    required TResult Function(int page) getNotifications,
    required TResult Function() getMoreNotifications,
    required TResult Function() getNotificationCount,
  }) {
    return getEventById(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String page, String limit)? getEventWithLimit,
    TResult? Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult? Function(String tag)? getEventWithTag,
    TResult? Function(String search, String page, String limit)? getEventWithSearch,
    TResult? Function(String id)? getEventById,
    TResult? Function(int page)? getNotifications,
    TResult? Function()? getMoreNotifications,
    TResult? Function()? getNotificationCount,
  }) {
    return getEventById?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String page, String limit)? getEventWithLimit,
    TResult Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult Function(String tag)? getEventWithTag,
    TResult Function(String search, String page, String limit)? getEventWithSearch,
    TResult Function(String id)? getEventById,
    TResult Function(int page)? getNotifications,
    TResult Function()? getMoreNotifications,
    TResult Function()? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getEventById != null) {
      return getEventById(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetEventWithLimitEvent value) getEventWithLimit,
    required TResult Function(GetEventWithDatesEvent value) getEventWithDates,
    required TResult Function(GetEventWithTagEvent value) getEventWithTag,
    required TResult Function(GetEventWithSearchEvent value) getEventWithSearch,
    required TResult Function(GetEventByIdEvent value) getEventById,
    required TResult Function(GetNotificationsEvent value) getNotifications,
    required TResult Function(GetMoreNotificationsEvent value) getMoreNotifications,
    required TResult Function(GetNotificationCountEvent value) getNotificationCount,
  }) {
    return getEventById(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult? Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult? Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult? Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult? Function(GetEventByIdEvent value)? getEventById,
    TResult? Function(GetNotificationsEvent value)? getNotifications,
    TResult? Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult? Function(GetNotificationCountEvent value)? getNotificationCount,
  }) {
    return getEventById?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult Function(GetEventByIdEvent value)? getEventById,
    TResult Function(GetNotificationsEvent value)? getNotifications,
    TResult Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult Function(GetNotificationCountEvent value)? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getEventById != null) {
      return getEventById(this);
    }
    return orElse();
  }
}

abstract class GetEventByIdEvent implements HomeEvent {
  const factory GetEventByIdEvent({required final String id}) = _$GetEventByIdEventImpl;

  String get id;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetEventByIdEventImplCopyWith<_$GetEventByIdEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetNotificationsEventImplCopyWith<$Res> {
  factory _$$GetNotificationsEventImplCopyWith(
          _$GetNotificationsEventImpl value, $Res Function(_$GetNotificationsEventImpl) then) =
      __$$GetNotificationsEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int page});
}

/// @nodoc
class __$$GetNotificationsEventImplCopyWithImpl<$Res> extends _$HomeEventCopyWithImpl<$Res, _$GetNotificationsEventImpl>
    implements _$$GetNotificationsEventImplCopyWith<$Res> {
  __$$GetNotificationsEventImplCopyWithImpl(
      _$GetNotificationsEventImpl _value, $Res Function(_$GetNotificationsEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
  }) {
    return _then(_$GetNotificationsEventImpl(
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$GetNotificationsEventImpl implements GetNotificationsEvent {
  const _$GetNotificationsEventImpl({required this.page});

  @override
  final int page;

  @override
  String toString() {
    return 'HomeEvent.getNotifications(page: $page)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetNotificationsEventImpl &&
            (identical(other.page, page) || other.page == page));
  }

  @override
  int get hashCode => Object.hash(runtimeType, page);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetNotificationsEventImplCopyWith<_$GetNotificationsEventImpl> get copyWith =>
      __$$GetNotificationsEventImplCopyWithImpl<_$GetNotificationsEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String page, String limit) getEventWithLimit,
    required TResult Function(DateTime startDate, DateTime endDate) getEventWithDates,
    required TResult Function(String tag) getEventWithTag,
    required TResult Function(String search, String page, String limit) getEventWithSearch,
    required TResult Function(String id) getEventById,
    required TResult Function(int page) getNotifications,
    required TResult Function() getMoreNotifications,
    required TResult Function() getNotificationCount,
  }) {
    return getNotifications(page);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String page, String limit)? getEventWithLimit,
    TResult? Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult? Function(String tag)? getEventWithTag,
    TResult? Function(String search, String page, String limit)? getEventWithSearch,
    TResult? Function(String id)? getEventById,
    TResult? Function(int page)? getNotifications,
    TResult? Function()? getMoreNotifications,
    TResult? Function()? getNotificationCount,
  }) {
    return getNotifications?.call(page);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String page, String limit)? getEventWithLimit,
    TResult Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult Function(String tag)? getEventWithTag,
    TResult Function(String search, String page, String limit)? getEventWithSearch,
    TResult Function(String id)? getEventById,
    TResult Function(int page)? getNotifications,
    TResult Function()? getMoreNotifications,
    TResult Function()? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getNotifications != null) {
      return getNotifications(page);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetEventWithLimitEvent value) getEventWithLimit,
    required TResult Function(GetEventWithDatesEvent value) getEventWithDates,
    required TResult Function(GetEventWithTagEvent value) getEventWithTag,
    required TResult Function(GetEventWithSearchEvent value) getEventWithSearch,
    required TResult Function(GetEventByIdEvent value) getEventById,
    required TResult Function(GetNotificationsEvent value) getNotifications,
    required TResult Function(GetMoreNotificationsEvent value) getMoreNotifications,
    required TResult Function(GetNotificationCountEvent value) getNotificationCount,
  }) {
    return getNotifications(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult? Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult? Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult? Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult? Function(GetEventByIdEvent value)? getEventById,
    TResult? Function(GetNotificationsEvent value)? getNotifications,
    TResult? Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult? Function(GetNotificationCountEvent value)? getNotificationCount,
  }) {
    return getNotifications?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult Function(GetEventByIdEvent value)? getEventById,
    TResult Function(GetNotificationsEvent value)? getNotifications,
    TResult Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult Function(GetNotificationCountEvent value)? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getNotifications != null) {
      return getNotifications(this);
    }
    return orElse();
  }
}

abstract class GetNotificationsEvent implements HomeEvent {
  const factory GetNotificationsEvent({required final int page}) = _$GetNotificationsEventImpl;

  int get page;

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetNotificationsEventImplCopyWith<_$GetNotificationsEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetMoreNotificationsEventImplCopyWith<$Res> {
  factory _$$GetMoreNotificationsEventImplCopyWith(
          _$GetMoreNotificationsEventImpl value, $Res Function(_$GetMoreNotificationsEventImpl) then) =
      __$$GetMoreNotificationsEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetMoreNotificationsEventImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$GetMoreNotificationsEventImpl>
    implements _$$GetMoreNotificationsEventImplCopyWith<$Res> {
  __$$GetMoreNotificationsEventImplCopyWithImpl(
      _$GetMoreNotificationsEventImpl _value, $Res Function(_$GetMoreNotificationsEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetMoreNotificationsEventImpl implements GetMoreNotificationsEvent {
  const _$GetMoreNotificationsEventImpl();

  @override
  String toString() {
    return 'HomeEvent.getMoreNotifications()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _$GetMoreNotificationsEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String page, String limit) getEventWithLimit,
    required TResult Function(DateTime startDate, DateTime endDate) getEventWithDates,
    required TResult Function(String tag) getEventWithTag,
    required TResult Function(String search, String page, String limit) getEventWithSearch,
    required TResult Function(String id) getEventById,
    required TResult Function(int page) getNotifications,
    required TResult Function() getMoreNotifications,
    required TResult Function() getNotificationCount,
  }) {
    return getMoreNotifications();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String page, String limit)? getEventWithLimit,
    TResult? Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult? Function(String tag)? getEventWithTag,
    TResult? Function(String search, String page, String limit)? getEventWithSearch,
    TResult? Function(String id)? getEventById,
    TResult? Function(int page)? getNotifications,
    TResult? Function()? getMoreNotifications,
    TResult? Function()? getNotificationCount,
  }) {
    return getMoreNotifications?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String page, String limit)? getEventWithLimit,
    TResult Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult Function(String tag)? getEventWithTag,
    TResult Function(String search, String page, String limit)? getEventWithSearch,
    TResult Function(String id)? getEventById,
    TResult Function(int page)? getNotifications,
    TResult Function()? getMoreNotifications,
    TResult Function()? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getMoreNotifications != null) {
      return getMoreNotifications();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetEventWithLimitEvent value) getEventWithLimit,
    required TResult Function(GetEventWithDatesEvent value) getEventWithDates,
    required TResult Function(GetEventWithTagEvent value) getEventWithTag,
    required TResult Function(GetEventWithSearchEvent value) getEventWithSearch,
    required TResult Function(GetEventByIdEvent value) getEventById,
    required TResult Function(GetNotificationsEvent value) getNotifications,
    required TResult Function(GetMoreNotificationsEvent value) getMoreNotifications,
    required TResult Function(GetNotificationCountEvent value) getNotificationCount,
  }) {
    return getMoreNotifications(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult? Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult? Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult? Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult? Function(GetEventByIdEvent value)? getEventById,
    TResult? Function(GetNotificationsEvent value)? getNotifications,
    TResult? Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult? Function(GetNotificationCountEvent value)? getNotificationCount,
  }) {
    return getMoreNotifications?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult Function(GetEventByIdEvent value)? getEventById,
    TResult Function(GetNotificationsEvent value)? getNotifications,
    TResult Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult Function(GetNotificationCountEvent value)? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getMoreNotifications != null) {
      return getMoreNotifications(this);
    }
    return orElse();
  }
}

abstract class GetMoreNotificationsEvent implements HomeEvent {
  const factory GetMoreNotificationsEvent() = _$GetMoreNotificationsEventImpl;
}

/// @nodoc
abstract class _$$GetNotificationCountEventImplCopyWith<$Res> {
  factory _$$GetNotificationCountEventImplCopyWith(
          _$GetNotificationCountEventImpl value, $Res Function(_$GetNotificationCountEventImpl) then) =
      __$$GetNotificationCountEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetNotificationCountEventImplCopyWithImpl<$Res>
    extends _$HomeEventCopyWithImpl<$Res, _$GetNotificationCountEventImpl>
    implements _$$GetNotificationCountEventImplCopyWith<$Res> {
  __$$GetNotificationCountEventImplCopyWithImpl(
      _$GetNotificationCountEventImpl _value, $Res Function(_$GetNotificationCountEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetNotificationCountEventImpl implements GetNotificationCountEvent {
  const _$GetNotificationCountEventImpl();

  @override
  String toString() {
    return 'HomeEvent.getNotificationCount()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _$GetNotificationCountEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String page, String limit) getEventWithLimit,
    required TResult Function(DateTime startDate, DateTime endDate) getEventWithDates,
    required TResult Function(String tag) getEventWithTag,
    required TResult Function(String search, String page, String limit) getEventWithSearch,
    required TResult Function(String id) getEventById,
    required TResult Function(int page) getNotifications,
    required TResult Function() getMoreNotifications,
    required TResult Function() getNotificationCount,
  }) {
    return getNotificationCount();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String page, String limit)? getEventWithLimit,
    TResult? Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult? Function(String tag)? getEventWithTag,
    TResult? Function(String search, String page, String limit)? getEventWithSearch,
    TResult? Function(String id)? getEventById,
    TResult? Function(int page)? getNotifications,
    TResult? Function()? getMoreNotifications,
    TResult? Function()? getNotificationCount,
  }) {
    return getNotificationCount?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String page, String limit)? getEventWithLimit,
    TResult Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult Function(String tag)? getEventWithTag,
    TResult Function(String search, String page, String limit)? getEventWithSearch,
    TResult Function(String id)? getEventById,
    TResult Function(int page)? getNotifications,
    TResult Function()? getMoreNotifications,
    TResult Function()? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getNotificationCount != null) {
      return getNotificationCount();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetEventWithLimitEvent value) getEventWithLimit,
    required TResult Function(GetEventWithDatesEvent value) getEventWithDates,
    required TResult Function(GetEventWithTagEvent value) getEventWithTag,
    required TResult Function(GetEventWithSearchEvent value) getEventWithSearch,
    required TResult Function(GetEventByIdEvent value) getEventById,
    required TResult Function(GetNotificationsEvent value) getNotifications,
    required TResult Function(GetMoreNotificationsEvent value) getMoreNotifications,
    required TResult Function(GetNotificationCountEvent value) getNotificationCount,
  }) {
    return getNotificationCount(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult? Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult? Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult? Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult? Function(GetEventByIdEvent value)? getEventById,
    TResult? Function(GetNotificationsEvent value)? getNotifications,
    TResult? Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult? Function(GetNotificationCountEvent value)? getNotificationCount,
  }) {
    return getNotificationCount?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetEventWithLimitEvent value)? getEventWithLimit,
    TResult Function(GetEventWithDatesEvent value)? getEventWithDates,
    TResult Function(GetEventWithTagEvent value)? getEventWithTag,
    TResult Function(GetEventWithSearchEvent value)? getEventWithSearch,
    TResult Function(GetEventByIdEvent value)? getEventById,
    TResult Function(GetNotificationsEvent value)? getNotifications,
    TResult Function(GetMoreNotificationsEvent value)? getMoreNotifications,
    TResult Function(GetNotificationCountEvent value)? getNotificationCount,
    required TResult orElse(),
  }) {
    if (getNotificationCount != null) {
      return getNotificationCount(this);
    }
    return orElse();
  }
}

abstract class GetNotificationCountEvent implements HomeEvent {
  const factory GetNotificationCountEvent() = _$GetNotificationCountEventImpl;
}

/// @nodoc
mixin _$HomeState {
  HomeStatus get status => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;
  EventModel? get exploreEventModel => throw _privateConstructorUsedError;
  EventModel? get happenNowEventModel => throw _privateConstructorUsedError;
  EventModel? get tagsEventModel => throw _privateConstructorUsedError;
  EventModel? get searchModel => throw _privateConstructorUsedError;
  Event? get event => throw _privateConstructorUsedError;
  NotificationData? get notifications => throw _privateConstructorUsedError;
  int get notificationCount => throw _privateConstructorUsedError;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HomeStateCopyWith<HomeState> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HomeStateCopyWith<$Res> {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) then) = _$HomeStateCopyWithImpl<$Res, HomeState>;
  @useResult
  $Res call(
      {HomeStatus status,
      String errorMessage,
      EventModel? exploreEventModel,
      EventModel? happenNowEventModel,
      EventModel? tagsEventModel,
      EventModel? searchModel,
      Event? event,
      NotificationData? notifications,
      int notificationCount});

  $EventModelCopyWith<$Res>? get exploreEventModel;
  $EventModelCopyWith<$Res>? get happenNowEventModel;
  $EventModelCopyWith<$Res>? get tagsEventModel;
  $EventModelCopyWith<$Res>? get searchModel;
  $EventCopyWith<$Res>? get event;
  $NotificationDataCopyWith<$Res>? get notifications;
}

/// @nodoc
class _$HomeStateCopyWithImpl<$Res, $Val extends HomeState> implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? errorMessage = null,
    Object? exploreEventModel = freezed,
    Object? happenNowEventModel = freezed,
    Object? tagsEventModel = freezed,
    Object? searchModel = freezed,
    Object? event = freezed,
    Object? notifications = freezed,
    Object? notificationCount = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as HomeStatus,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      exploreEventModel: freezed == exploreEventModel
          ? _value.exploreEventModel
          : exploreEventModel // ignore: cast_nullable_to_non_nullable
              as EventModel?,
      happenNowEventModel: freezed == happenNowEventModel
          ? _value.happenNowEventModel
          : happenNowEventModel // ignore: cast_nullable_to_non_nullable
              as EventModel?,
      tagsEventModel: freezed == tagsEventModel
          ? _value.tagsEventModel
          : tagsEventModel // ignore: cast_nullable_to_non_nullable
              as EventModel?,
      searchModel: freezed == searchModel
          ? _value.searchModel
          : searchModel // ignore: cast_nullable_to_non_nullable
              as EventModel?,
      event: freezed == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as Event?,
      notifications: freezed == notifications
          ? _value.notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as NotificationData?,
      notificationCount: null == notificationCount
          ? _value.notificationCount
          : notificationCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventModelCopyWith<$Res>? get exploreEventModel {
    if (_value.exploreEventModel == null) {
      return null;
    }

    return $EventModelCopyWith<$Res>(_value.exploreEventModel!, (value) {
      return _then(_value.copyWith(exploreEventModel: value) as $Val);
    });
  }

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventModelCopyWith<$Res>? get happenNowEventModel {
    if (_value.happenNowEventModel == null) {
      return null;
    }

    return $EventModelCopyWith<$Res>(_value.happenNowEventModel!, (value) {
      return _then(_value.copyWith(happenNowEventModel: value) as $Val);
    });
  }

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventModelCopyWith<$Res>? get tagsEventModel {
    if (_value.tagsEventModel == null) {
      return null;
    }

    return $EventModelCopyWith<$Res>(_value.tagsEventModel!, (value) {
      return _then(_value.copyWith(tagsEventModel: value) as $Val);
    });
  }

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventModelCopyWith<$Res>? get searchModel {
    if (_value.searchModel == null) {
      return null;
    }

    return $EventModelCopyWith<$Res>(_value.searchModel!, (value) {
      return _then(_value.copyWith(searchModel: value) as $Val);
    });
  }

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventCopyWith<$Res>? get event {
    if (_value.event == null) {
      return null;
    }

    return $EventCopyWith<$Res>(_value.event!, (value) {
      return _then(_value.copyWith(event: value) as $Val);
    });
  }

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NotificationDataCopyWith<$Res>? get notifications {
    if (_value.notifications == null) {
      return null;
    }

    return $NotificationDataCopyWith<$Res>(_value.notifications!, (value) {
      return _then(_value.copyWith(notifications: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$HomeStateImplCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$$HomeStateImplCopyWith(_$HomeStateImpl value, $Res Function(_$HomeStateImpl) then) =
      __$$HomeStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {HomeStatus status,
      String errorMessage,
      EventModel? exploreEventModel,
      EventModel? happenNowEventModel,
      EventModel? tagsEventModel,
      EventModel? searchModel,
      Event? event,
      NotificationData? notifications,
      int notificationCount});

  @override
  $EventModelCopyWith<$Res>? get exploreEventModel;
  @override
  $EventModelCopyWith<$Res>? get happenNowEventModel;
  @override
  $EventModelCopyWith<$Res>? get tagsEventModel;
  @override
  $EventModelCopyWith<$Res>? get searchModel;
  @override
  $EventCopyWith<$Res>? get event;
  @override
  $NotificationDataCopyWith<$Res>? get notifications;
}

/// @nodoc
class __$$HomeStateImplCopyWithImpl<$Res> extends _$HomeStateCopyWithImpl<$Res, _$HomeStateImpl>
    implements _$$HomeStateImplCopyWith<$Res> {
  __$$HomeStateImplCopyWithImpl(_$HomeStateImpl _value, $Res Function(_$HomeStateImpl) _then) : super(_value, _then);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? errorMessage = null,
    Object? exploreEventModel = freezed,
    Object? happenNowEventModel = freezed,
    Object? tagsEventModel = freezed,
    Object? searchModel = freezed,
    Object? event = freezed,
    Object? notifications = freezed,
    Object? notificationCount = null,
  }) {
    return _then(_$HomeStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as HomeStatus,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      exploreEventModel: freezed == exploreEventModel
          ? _value.exploreEventModel
          : exploreEventModel // ignore: cast_nullable_to_non_nullable
              as EventModel?,
      happenNowEventModel: freezed == happenNowEventModel
          ? _value.happenNowEventModel
          : happenNowEventModel // ignore: cast_nullable_to_non_nullable
              as EventModel?,
      tagsEventModel: freezed == tagsEventModel
          ? _value.tagsEventModel
          : tagsEventModel // ignore: cast_nullable_to_non_nullable
              as EventModel?,
      searchModel: freezed == searchModel
          ? _value.searchModel
          : searchModel // ignore: cast_nullable_to_non_nullable
              as EventModel?,
      event: freezed == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as Event?,
      notifications: freezed == notifications
          ? _value.notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as NotificationData?,
      notificationCount: null == notificationCount
          ? _value.notificationCount
          : notificationCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$HomeStateImpl implements _HomeState {
  const _$HomeStateImpl(
      {this.status = HomeStatus.initial,
      this.errorMessage = '',
      this.exploreEventModel,
      this.happenNowEventModel,
      this.tagsEventModel,
      this.searchModel,
      this.event,
      this.notifications,
      this.notificationCount = 0});

  @override
  @JsonKey()
  final HomeStatus status;
  @override
  @JsonKey()
  final String errorMessage;
  @override
  final EventModel? exploreEventModel;
  @override
  final EventModel? happenNowEventModel;
  @override
  final EventModel? tagsEventModel;
  @override
  final EventModel? searchModel;
  @override
  final Event? event;
  @override
  final NotificationData? notifications;
  @override
  @JsonKey()
  final int notificationCount;

  @override
  String toString() {
    return 'HomeState(status: $status, errorMessage: $errorMessage, exploreEventModel: $exploreEventModel, happenNowEventModel: $happenNowEventModel, tagsEventModel: $tagsEventModel, searchModel: $searchModel, event: $event, notifications: $notifications, notificationCount: $notificationCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HomeStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage) &&
            (identical(other.exploreEventModel, exploreEventModel) || other.exploreEventModel == exploreEventModel) &&
            (identical(other.happenNowEventModel, happenNowEventModel) ||
                other.happenNowEventModel == happenNowEventModel) &&
            (identical(other.tagsEventModel, tagsEventModel) || other.tagsEventModel == tagsEventModel) &&
            (identical(other.searchModel, searchModel) || other.searchModel == searchModel) &&
            (identical(other.event, event) || other.event == event) &&
            (identical(other.notifications, notifications) || other.notifications == notifications) &&
            (identical(other.notificationCount, notificationCount) || other.notificationCount == notificationCount));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, errorMessage, exploreEventModel, happenNowEventModel,
      tagsEventModel, searchModel, event, notifications, notificationCount);

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith =>
      __$$HomeStateImplCopyWithImpl<_$HomeStateImpl>(this, _$identity);
}

abstract class _HomeState implements HomeState {
  const factory _HomeState(
      {final HomeStatus status,
      final String errorMessage,
      final EventModel? exploreEventModel,
      final EventModel? happenNowEventModel,
      final EventModel? tagsEventModel,
      final EventModel? searchModel,
      final Event? event,
      final NotificationData? notifications,
      final int notificationCount}) = _$HomeStateImpl;

  @override
  HomeStatus get status;
  @override
  String get errorMessage;
  @override
  EventModel? get exploreEventModel;
  @override
  EventModel? get happenNowEventModel;
  @override
  EventModel? get tagsEventModel;
  @override
  EventModel? get searchModel;
  @override
  Event? get event;
  @override
  NotificationData? get notifications;
  @override
  int get notificationCount;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith => throw _privateConstructorUsedError;
}
