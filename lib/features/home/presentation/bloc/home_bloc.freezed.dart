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
    required TResult Function() getNotifications,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String page, String limit)? getEventWithLimit,
    TResult? Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult? Function(String tag)? getEventWithTag,
    TResult? Function(String search, String page, String limit)? getEventWithSearch,
    TResult? Function(String id)? getEventById,
    TResult? Function()? getNotifications,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String page, String limit)? getEventWithLimit,
    TResult Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult Function(String tag)? getEventWithTag,
    TResult Function(String search, String page, String limit)? getEventWithSearch,
    TResult Function(String id)? getEventById,
    TResult Function()? getNotifications,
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
    required TResult Function() getNotifications,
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
    TResult? Function()? getNotifications,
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
    TResult Function()? getNotifications,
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
    required TResult Function() getNotifications,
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
    TResult? Function()? getNotifications,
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
    TResult Function()? getNotifications,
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
    required TResult Function() getNotifications,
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
    TResult? Function()? getNotifications,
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
    TResult Function()? getNotifications,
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
    required TResult Function() getNotifications,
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
    TResult? Function()? getNotifications,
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
    TResult Function()? getNotifications,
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
    required TResult Function() getNotifications,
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
    TResult? Function()? getNotifications,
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
    TResult Function()? getNotifications,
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
}

/// @nodoc
class __$$GetNotificationsEventImplCopyWithImpl<$Res> extends _$HomeEventCopyWithImpl<$Res, _$GetNotificationsEventImpl>
    implements _$$GetNotificationsEventImplCopyWith<$Res> {
  __$$GetNotificationsEventImplCopyWithImpl(
      _$GetNotificationsEventImpl _value, $Res Function(_$GetNotificationsEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of HomeEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetNotificationsEventImpl implements GetNotificationsEvent {
  const _$GetNotificationsEventImpl();

  @override
  String toString() {
    return 'HomeEvent.getNotifications()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _$GetNotificationsEventImpl);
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
    required TResult Function() getNotifications,
  }) {
    return getNotifications();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String page, String limit)? getEventWithLimit,
    TResult? Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult? Function(String tag)? getEventWithTag,
    TResult? Function(String search, String page, String limit)? getEventWithSearch,
    TResult? Function(String id)? getEventById,
    TResult? Function()? getNotifications,
  }) {
    return getNotifications?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String page, String limit)? getEventWithLimit,
    TResult Function(DateTime startDate, DateTime endDate)? getEventWithDates,
    TResult Function(String tag)? getEventWithTag,
    TResult Function(String search, String page, String limit)? getEventWithSearch,
    TResult Function(String id)? getEventById,
    TResult Function()? getNotifications,
    required TResult orElse(),
  }) {
    if (getNotifications != null) {
      return getNotifications();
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
    required TResult orElse(),
  }) {
    if (getNotifications != null) {
      return getNotifications(this);
    }
    return orElse();
  }
}

abstract class GetNotificationsEvent implements HomeEvent {
  const factory GetNotificationsEvent() = _$GetNotificationsEventImpl;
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
  List<NotificationModel>? get notifications => throw _privateConstructorUsedError;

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
      List<NotificationModel>? notifications});

  $EventModelCopyWith<$Res>? get exploreEventModel;
  $EventModelCopyWith<$Res>? get happenNowEventModel;
  $EventModelCopyWith<$Res>? get tagsEventModel;
  $EventModelCopyWith<$Res>? get searchModel;
  $EventCopyWith<$Res>? get event;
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
              as List<NotificationModel>?,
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
      List<NotificationModel>? notifications});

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
          ? _value._notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as List<NotificationModel>?,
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
      final List<NotificationModel>? notifications})
      : _notifications = notifications;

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
  final List<NotificationModel>? _notifications;
  @override
  List<NotificationModel>? get notifications {
    final value = _notifications;
    if (value == null) return null;
    if (_notifications is EqualUnmodifiableListView) return _notifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'HomeState(status: $status, errorMessage: $errorMessage, exploreEventModel: $exploreEventModel, happenNowEventModel: $happenNowEventModel, tagsEventModel: $tagsEventModel, searchModel: $searchModel, event: $event, notifications: $notifications)';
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
            const DeepCollectionEquality().equals(other._notifications, _notifications));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, errorMessage, exploreEventModel, happenNowEventModel,
      tagsEventModel, searchModel, event, const DeepCollectionEquality().hash(_notifications));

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
      final List<NotificationModel>? notifications}) = _$HomeStateImpl;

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
  List<NotificationModel>? get notifications;

  /// Create a copy of HomeState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HomeStateImplCopyWith<_$HomeStateImpl> get copyWith => throw _privateConstructorUsedError;
}
