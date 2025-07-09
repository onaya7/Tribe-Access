// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'yourevent_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$YourEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
    required TResult Function(String eventId) getOrderSummary,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) incrementTicket,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) decrementTicket,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketApple,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketCard,
    required TResult Function(String paymentId) getOrderDetails,
    required TResult Function() getUserTickets,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
    TResult? Function(String eventId)? getOrderSummary,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult? Function(String paymentId)? getOrderDetails,
    TResult? Function()? getUserTickets,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    TResult Function(String eventId)? getOrderSummary,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult Function(String paymentId)? getOrderDetails,
    TResult Function()? getUserTickets,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
    required TResult Function(GetOrderSummary value) getOrderSummary,
    required TResult Function(IncrementTicket value) incrementTicket,
    required TResult Function(DecrementTicket value) decrementTicket,
    required TResult Function(PurchaseTicketApple value) purchaseTicketApple,
    required TResult Function(PurchaseTicketCard value) purchaseTicketCard,
    required TResult Function(GetOrderDetails value) getOrderDetails,
    required TResult Function(GetUserTickets value) getUserTickets,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
    TResult? Function(GetOrderSummary value)? getOrderSummary,
    TResult? Function(IncrementTicket value)? incrementTicket,
    TResult? Function(DecrementTicket value)? decrementTicket,
    TResult? Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult? Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult? Function(GetOrderDetails value)? getOrderDetails,
    TResult? Function(GetUserTickets value)? getUserTickets,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    TResult Function(GetOrderSummary value)? getOrderSummary,
    TResult Function(IncrementTicket value)? incrementTicket,
    TResult Function(DecrementTicket value)? decrementTicket,
    TResult Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult Function(GetOrderDetails value)? getOrderDetails,
    TResult Function(GetUserTickets value)? getUserTickets,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $YourEventCopyWith<$Res> {
  factory $YourEventCopyWith(YourEvent value, $Res Function(YourEvent) then) = _$YourEventCopyWithImpl<$Res, YourEvent>;
}

/// @nodoc
class _$YourEventCopyWithImpl<$Res, $Val extends YourEvent> implements $YourEventCopyWith<$Res> {
  _$YourEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$GetUserEventImplCopyWith<$Res> {
  factory _$$GetUserEventImplCopyWith(_$GetUserEventImpl value, $Res Function(_$GetUserEventImpl) then) =
      __$$GetUserEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String status});
}

/// @nodoc
class __$$GetUserEventImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$GetUserEventImpl>
    implements _$$GetUserEventImplCopyWith<$Res> {
  __$$GetUserEventImplCopyWithImpl(_$GetUserEventImpl _value, $Res Function(_$GetUserEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
  }) {
    return _then(_$GetUserEventImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetUserEventImpl implements GetUserEvent {
  const _$GetUserEventImpl({required this.status});

  @override
  final String status;

  @override
  String toString() {
    return 'YourEvent.getUserEvent(status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetUserEventImpl &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetUserEventImplCopyWith<_$GetUserEventImpl> get copyWith =>
      __$$GetUserEventImplCopyWithImpl<_$GetUserEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
    required TResult Function(String eventId) getOrderSummary,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) incrementTicket,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) decrementTicket,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketApple,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketCard,
    required TResult Function(String paymentId) getOrderDetails,
    required TResult Function() getUserTickets,
  }) {
    return getUserEvent(status);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
    TResult? Function(String eventId)? getOrderSummary,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult? Function(String paymentId)? getOrderDetails,
    TResult? Function()? getUserTickets,
  }) {
    return getUserEvent?.call(status);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    TResult Function(String eventId)? getOrderSummary,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult Function(String paymentId)? getOrderDetails,
    TResult Function()? getUserTickets,
    required TResult orElse(),
  }) {
    if (getUserEvent != null) {
      return getUserEvent(status);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
    required TResult Function(GetOrderSummary value) getOrderSummary,
    required TResult Function(IncrementTicket value) incrementTicket,
    required TResult Function(DecrementTicket value) decrementTicket,
    required TResult Function(PurchaseTicketApple value) purchaseTicketApple,
    required TResult Function(PurchaseTicketCard value) purchaseTicketCard,
    required TResult Function(GetOrderDetails value) getOrderDetails,
    required TResult Function(GetUserTickets value) getUserTickets,
  }) {
    return getUserEvent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
    TResult? Function(GetOrderSummary value)? getOrderSummary,
    TResult? Function(IncrementTicket value)? incrementTicket,
    TResult? Function(DecrementTicket value)? decrementTicket,
    TResult? Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult? Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult? Function(GetOrderDetails value)? getOrderDetails,
    TResult? Function(GetUserTickets value)? getUserTickets,
  }) {
    return getUserEvent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    TResult Function(GetOrderSummary value)? getOrderSummary,
    TResult Function(IncrementTicket value)? incrementTicket,
    TResult Function(DecrementTicket value)? decrementTicket,
    TResult Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult Function(GetOrderDetails value)? getOrderDetails,
    TResult Function(GetUserTickets value)? getUserTickets,
    required TResult orElse(),
  }) {
    if (getUserEvent != null) {
      return getUserEvent(this);
    }
    return orElse();
  }
}

abstract class GetUserEvent implements YourEvent {
  const factory GetUserEvent({required final String status}) = _$GetUserEventImpl;

  String get status;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetUserEventImplCopyWith<_$GetUserEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetEventDetailsImplCopyWith<$Res> {
  factory _$$GetEventDetailsImplCopyWith(_$GetEventDetailsImpl value, $Res Function(_$GetEventDetailsImpl) then) =
      __$$GetEventDetailsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String eventId});
}

/// @nodoc
class __$$GetEventDetailsImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$GetEventDetailsImpl>
    implements _$$GetEventDetailsImplCopyWith<$Res> {
  __$$GetEventDetailsImplCopyWithImpl(_$GetEventDetailsImpl _value, $Res Function(_$GetEventDetailsImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? eventId = null,
  }) {
    return _then(_$GetEventDetailsImpl(
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetEventDetailsImpl implements GetEventDetails {
  const _$GetEventDetailsImpl({required this.eventId});

  @override
  final String eventId;

  @override
  String toString() {
    return 'YourEvent.getEventDetails(eventId: $eventId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetEventDetailsImpl &&
            (identical(other.eventId, eventId) || other.eventId == eventId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, eventId);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetEventDetailsImplCopyWith<_$GetEventDetailsImpl> get copyWith =>
      __$$GetEventDetailsImplCopyWithImpl<_$GetEventDetailsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
    required TResult Function(String eventId) getOrderSummary,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) incrementTicket,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) decrementTicket,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketApple,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketCard,
    required TResult Function(String paymentId) getOrderDetails,
    required TResult Function() getUserTickets,
  }) {
    return getEventDetails(eventId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
    TResult? Function(String eventId)? getOrderSummary,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult? Function(String paymentId)? getOrderDetails,
    TResult? Function()? getUserTickets,
  }) {
    return getEventDetails?.call(eventId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    TResult Function(String eventId)? getOrderSummary,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult Function(String paymentId)? getOrderDetails,
    TResult Function()? getUserTickets,
    required TResult orElse(),
  }) {
    if (getEventDetails != null) {
      return getEventDetails(eventId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
    required TResult Function(GetOrderSummary value) getOrderSummary,
    required TResult Function(IncrementTicket value) incrementTicket,
    required TResult Function(DecrementTicket value) decrementTicket,
    required TResult Function(PurchaseTicketApple value) purchaseTicketApple,
    required TResult Function(PurchaseTicketCard value) purchaseTicketCard,
    required TResult Function(GetOrderDetails value) getOrderDetails,
    required TResult Function(GetUserTickets value) getUserTickets,
  }) {
    return getEventDetails(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
    TResult? Function(GetOrderSummary value)? getOrderSummary,
    TResult? Function(IncrementTicket value)? incrementTicket,
    TResult? Function(DecrementTicket value)? decrementTicket,
    TResult? Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult? Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult? Function(GetOrderDetails value)? getOrderDetails,
    TResult? Function(GetUserTickets value)? getUserTickets,
  }) {
    return getEventDetails?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    TResult Function(GetOrderSummary value)? getOrderSummary,
    TResult Function(IncrementTicket value)? incrementTicket,
    TResult Function(DecrementTicket value)? decrementTicket,
    TResult Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult Function(GetOrderDetails value)? getOrderDetails,
    TResult Function(GetUserTickets value)? getUserTickets,
    required TResult orElse(),
  }) {
    if (getEventDetails != null) {
      return getEventDetails(this);
    }
    return orElse();
  }
}

abstract class GetEventDetails implements YourEvent {
  const factory GetEventDetails({required final String eventId}) = _$GetEventDetailsImpl;

  String get eventId;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetEventDetailsImplCopyWith<_$GetEventDetailsImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SaveEventImplCopyWith<$Res> {
  factory _$$SaveEventImplCopyWith(_$SaveEventImpl value, $Res Function(_$SaveEventImpl) then) =
      __$$SaveEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String eventId});
}

/// @nodoc
class __$$SaveEventImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$SaveEventImpl>
    implements _$$SaveEventImplCopyWith<$Res> {
  __$$SaveEventImplCopyWithImpl(_$SaveEventImpl _value, $Res Function(_$SaveEventImpl) _then) : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? eventId = null,
  }) {
    return _then(_$SaveEventImpl(
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SaveEventImpl implements SaveEvent {
  const _$SaveEventImpl({required this.eventId});

  @override
  final String eventId;

  @override
  String toString() {
    return 'YourEvent.saveEvent(eventId: $eventId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaveEventImpl &&
            (identical(other.eventId, eventId) || other.eventId == eventId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, eventId);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SaveEventImplCopyWith<_$SaveEventImpl> get copyWith =>
      __$$SaveEventImplCopyWithImpl<_$SaveEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
    required TResult Function(String eventId) getOrderSummary,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) incrementTicket,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) decrementTicket,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketApple,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketCard,
    required TResult Function(String paymentId) getOrderDetails,
    required TResult Function() getUserTickets,
  }) {
    return saveEvent(eventId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
    TResult? Function(String eventId)? getOrderSummary,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult? Function(String paymentId)? getOrderDetails,
    TResult? Function()? getUserTickets,
  }) {
    return saveEvent?.call(eventId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    TResult Function(String eventId)? getOrderSummary,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult Function(String paymentId)? getOrderDetails,
    TResult Function()? getUserTickets,
    required TResult orElse(),
  }) {
    if (saveEvent != null) {
      return saveEvent(eventId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
    required TResult Function(GetOrderSummary value) getOrderSummary,
    required TResult Function(IncrementTicket value) incrementTicket,
    required TResult Function(DecrementTicket value) decrementTicket,
    required TResult Function(PurchaseTicketApple value) purchaseTicketApple,
    required TResult Function(PurchaseTicketCard value) purchaseTicketCard,
    required TResult Function(GetOrderDetails value) getOrderDetails,
    required TResult Function(GetUserTickets value) getUserTickets,
  }) {
    return saveEvent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
    TResult? Function(GetOrderSummary value)? getOrderSummary,
    TResult? Function(IncrementTicket value)? incrementTicket,
    TResult? Function(DecrementTicket value)? decrementTicket,
    TResult? Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult? Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult? Function(GetOrderDetails value)? getOrderDetails,
    TResult? Function(GetUserTickets value)? getUserTickets,
  }) {
    return saveEvent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    TResult Function(GetOrderSummary value)? getOrderSummary,
    TResult Function(IncrementTicket value)? incrementTicket,
    TResult Function(DecrementTicket value)? decrementTicket,
    TResult Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult Function(GetOrderDetails value)? getOrderDetails,
    TResult Function(GetUserTickets value)? getUserTickets,
    required TResult orElse(),
  }) {
    if (saveEvent != null) {
      return saveEvent(this);
    }
    return orElse();
  }
}

abstract class SaveEvent implements YourEvent {
  const factory SaveEvent({required final String eventId}) = _$SaveEventImpl;

  String get eventId;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SaveEventImplCopyWith<_$SaveEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnSaveEventImplCopyWith<$Res> {
  factory _$$UnSaveEventImplCopyWith(_$UnSaveEventImpl value, $Res Function(_$UnSaveEventImpl) then) =
      __$$UnSaveEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String eventId});
}

/// @nodoc
class __$$UnSaveEventImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$UnSaveEventImpl>
    implements _$$UnSaveEventImplCopyWith<$Res> {
  __$$UnSaveEventImplCopyWithImpl(_$UnSaveEventImpl _value, $Res Function(_$UnSaveEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? eventId = null,
  }) {
    return _then(_$UnSaveEventImpl(
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$UnSaveEventImpl implements UnSaveEvent {
  const _$UnSaveEventImpl({required this.eventId});

  @override
  final String eventId;

  @override
  String toString() {
    return 'YourEvent.unSaveEvent(eventId: $eventId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnSaveEventImpl &&
            (identical(other.eventId, eventId) || other.eventId == eventId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, eventId);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnSaveEventImplCopyWith<_$UnSaveEventImpl> get copyWith =>
      __$$UnSaveEventImplCopyWithImpl<_$UnSaveEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
    required TResult Function(String eventId) getOrderSummary,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) incrementTicket,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) decrementTicket,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketApple,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketCard,
    required TResult Function(String paymentId) getOrderDetails,
    required TResult Function() getUserTickets,
  }) {
    return unSaveEvent(eventId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
    TResult? Function(String eventId)? getOrderSummary,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult? Function(String paymentId)? getOrderDetails,
    TResult? Function()? getUserTickets,
  }) {
    return unSaveEvent?.call(eventId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    TResult Function(String eventId)? getOrderSummary,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult Function(String paymentId)? getOrderDetails,
    TResult Function()? getUserTickets,
    required TResult orElse(),
  }) {
    if (unSaveEvent != null) {
      return unSaveEvent(eventId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
    required TResult Function(GetOrderSummary value) getOrderSummary,
    required TResult Function(IncrementTicket value) incrementTicket,
    required TResult Function(DecrementTicket value) decrementTicket,
    required TResult Function(PurchaseTicketApple value) purchaseTicketApple,
    required TResult Function(PurchaseTicketCard value) purchaseTicketCard,
    required TResult Function(GetOrderDetails value) getOrderDetails,
    required TResult Function(GetUserTickets value) getUserTickets,
  }) {
    return unSaveEvent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
    TResult? Function(GetOrderSummary value)? getOrderSummary,
    TResult? Function(IncrementTicket value)? incrementTicket,
    TResult? Function(DecrementTicket value)? decrementTicket,
    TResult? Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult? Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult? Function(GetOrderDetails value)? getOrderDetails,
    TResult? Function(GetUserTickets value)? getUserTickets,
  }) {
    return unSaveEvent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    TResult Function(GetOrderSummary value)? getOrderSummary,
    TResult Function(IncrementTicket value)? incrementTicket,
    TResult Function(DecrementTicket value)? decrementTicket,
    TResult Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult Function(GetOrderDetails value)? getOrderDetails,
    TResult Function(GetUserTickets value)? getUserTickets,
    required TResult orElse(),
  }) {
    if (unSaveEvent != null) {
      return unSaveEvent(this);
    }
    return orElse();
  }
}

abstract class UnSaveEvent implements YourEvent {
  const factory UnSaveEvent({required final String eventId}) = _$UnSaveEventImpl;

  String get eventId;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnSaveEventImplCopyWith<_$UnSaveEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetOrderSummaryImplCopyWith<$Res> {
  factory _$$GetOrderSummaryImplCopyWith(_$GetOrderSummaryImpl value, $Res Function(_$GetOrderSummaryImpl) then) =
      __$$GetOrderSummaryImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String eventId});
}

/// @nodoc
class __$$GetOrderSummaryImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$GetOrderSummaryImpl>
    implements _$$GetOrderSummaryImplCopyWith<$Res> {
  __$$GetOrderSummaryImplCopyWithImpl(_$GetOrderSummaryImpl _value, $Res Function(_$GetOrderSummaryImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? eventId = null,
  }) {
    return _then(_$GetOrderSummaryImpl(
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetOrderSummaryImpl implements GetOrderSummary {
  const _$GetOrderSummaryImpl({required this.eventId});

  @override
  final String eventId;

  @override
  String toString() {
    return 'YourEvent.getOrderSummary(eventId: $eventId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetOrderSummaryImpl &&
            (identical(other.eventId, eventId) || other.eventId == eventId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, eventId);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetOrderSummaryImplCopyWith<_$GetOrderSummaryImpl> get copyWith =>
      __$$GetOrderSummaryImplCopyWithImpl<_$GetOrderSummaryImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
    required TResult Function(String eventId) getOrderSummary,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) incrementTicket,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) decrementTicket,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketApple,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketCard,
    required TResult Function(String paymentId) getOrderDetails,
    required TResult Function() getUserTickets,
  }) {
    return getOrderSummary(eventId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
    TResult? Function(String eventId)? getOrderSummary,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult? Function(String paymentId)? getOrderDetails,
    TResult? Function()? getUserTickets,
  }) {
    return getOrderSummary?.call(eventId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    TResult Function(String eventId)? getOrderSummary,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult Function(String paymentId)? getOrderDetails,
    TResult Function()? getUserTickets,
    required TResult orElse(),
  }) {
    if (getOrderSummary != null) {
      return getOrderSummary(eventId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
    required TResult Function(GetOrderSummary value) getOrderSummary,
    required TResult Function(IncrementTicket value) incrementTicket,
    required TResult Function(DecrementTicket value) decrementTicket,
    required TResult Function(PurchaseTicketApple value) purchaseTicketApple,
    required TResult Function(PurchaseTicketCard value) purchaseTicketCard,
    required TResult Function(GetOrderDetails value) getOrderDetails,
    required TResult Function(GetUserTickets value) getUserTickets,
  }) {
    return getOrderSummary(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
    TResult? Function(GetOrderSummary value)? getOrderSummary,
    TResult? Function(IncrementTicket value)? incrementTicket,
    TResult? Function(DecrementTicket value)? decrementTicket,
    TResult? Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult? Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult? Function(GetOrderDetails value)? getOrderDetails,
    TResult? Function(GetUserTickets value)? getUserTickets,
  }) {
    return getOrderSummary?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    TResult Function(GetOrderSummary value)? getOrderSummary,
    TResult Function(IncrementTicket value)? incrementTicket,
    TResult Function(DecrementTicket value)? decrementTicket,
    TResult Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult Function(GetOrderDetails value)? getOrderDetails,
    TResult Function(GetUserTickets value)? getUserTickets,
    required TResult orElse(),
  }) {
    if (getOrderSummary != null) {
      return getOrderSummary(this);
    }
    return orElse();
  }
}

abstract class GetOrderSummary implements YourEvent {
  const factory GetOrderSummary({required final String eventId}) = _$GetOrderSummaryImpl;

  String get eventId;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetOrderSummaryImplCopyWith<_$GetOrderSummaryImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$IncrementTicketImplCopyWith<$Res> {
  factory _$$IncrementTicketImplCopyWith(_$IncrementTicketImpl value, $Res Function(_$IncrementTicketImpl) then) =
      __$$IncrementTicketImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String eventId, Map<String, int> ticketQuantities});
}

/// @nodoc
class __$$IncrementTicketImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$IncrementTicketImpl>
    implements _$$IncrementTicketImplCopyWith<$Res> {
  __$$IncrementTicketImplCopyWithImpl(_$IncrementTicketImpl _value, $Res Function(_$IncrementTicketImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? eventId = null,
    Object? ticketQuantities = null,
  }) {
    return _then(_$IncrementTicketImpl(
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
      ticketQuantities: null == ticketQuantities
          ? _value._ticketQuantities
          : ticketQuantities // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
    ));
  }
}

/// @nodoc

class _$IncrementTicketImpl implements IncrementTicket {
  const _$IncrementTicketImpl({required this.eventId, required final Map<String, int> ticketQuantities})
      : _ticketQuantities = ticketQuantities;

  @override
  final String eventId;
  final Map<String, int> _ticketQuantities;
  @override
  Map<String, int> get ticketQuantities {
    if (_ticketQuantities is EqualUnmodifiableMapView) return _ticketQuantities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_ticketQuantities);
  }

  @override
  String toString() {
    return 'YourEvent.incrementTicket(eventId: $eventId, ticketQuantities: $ticketQuantities)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IncrementTicketImpl &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            const DeepCollectionEquality().equals(other._ticketQuantities, _ticketQuantities));
  }

  @override
  int get hashCode => Object.hash(runtimeType, eventId, const DeepCollectionEquality().hash(_ticketQuantities));

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IncrementTicketImplCopyWith<_$IncrementTicketImpl> get copyWith =>
      __$$IncrementTicketImplCopyWithImpl<_$IncrementTicketImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
    required TResult Function(String eventId) getOrderSummary,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) incrementTicket,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) decrementTicket,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketApple,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketCard,
    required TResult Function(String paymentId) getOrderDetails,
    required TResult Function() getUserTickets,
  }) {
    return incrementTicket(eventId, ticketQuantities);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
    TResult? Function(String eventId)? getOrderSummary,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult? Function(String paymentId)? getOrderDetails,
    TResult? Function()? getUserTickets,
  }) {
    return incrementTicket?.call(eventId, ticketQuantities);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    TResult Function(String eventId)? getOrderSummary,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult Function(String paymentId)? getOrderDetails,
    TResult Function()? getUserTickets,
    required TResult orElse(),
  }) {
    if (incrementTicket != null) {
      return incrementTicket(eventId, ticketQuantities);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
    required TResult Function(GetOrderSummary value) getOrderSummary,
    required TResult Function(IncrementTicket value) incrementTicket,
    required TResult Function(DecrementTicket value) decrementTicket,
    required TResult Function(PurchaseTicketApple value) purchaseTicketApple,
    required TResult Function(PurchaseTicketCard value) purchaseTicketCard,
    required TResult Function(GetOrderDetails value) getOrderDetails,
    required TResult Function(GetUserTickets value) getUserTickets,
  }) {
    return incrementTicket(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
    TResult? Function(GetOrderSummary value)? getOrderSummary,
    TResult? Function(IncrementTicket value)? incrementTicket,
    TResult? Function(DecrementTicket value)? decrementTicket,
    TResult? Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult? Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult? Function(GetOrderDetails value)? getOrderDetails,
    TResult? Function(GetUserTickets value)? getUserTickets,
  }) {
    return incrementTicket?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    TResult Function(GetOrderSummary value)? getOrderSummary,
    TResult Function(IncrementTicket value)? incrementTicket,
    TResult Function(DecrementTicket value)? decrementTicket,
    TResult Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult Function(GetOrderDetails value)? getOrderDetails,
    TResult Function(GetUserTickets value)? getUserTickets,
    required TResult orElse(),
  }) {
    if (incrementTicket != null) {
      return incrementTicket(this);
    }
    return orElse();
  }
}

abstract class IncrementTicket implements YourEvent {
  const factory IncrementTicket({required final String eventId, required final Map<String, int> ticketQuantities}) =
      _$IncrementTicketImpl;

  String get eventId;
  Map<String, int> get ticketQuantities;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IncrementTicketImplCopyWith<_$IncrementTicketImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$DecrementTicketImplCopyWith<$Res> {
  factory _$$DecrementTicketImplCopyWith(_$DecrementTicketImpl value, $Res Function(_$DecrementTicketImpl) then) =
      __$$DecrementTicketImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String eventId, Map<String, int> ticketQuantities});
}

/// @nodoc
class __$$DecrementTicketImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$DecrementTicketImpl>
    implements _$$DecrementTicketImplCopyWith<$Res> {
  __$$DecrementTicketImplCopyWithImpl(_$DecrementTicketImpl _value, $Res Function(_$DecrementTicketImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? eventId = null,
    Object? ticketQuantities = null,
  }) {
    return _then(_$DecrementTicketImpl(
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
      ticketQuantities: null == ticketQuantities
          ? _value._ticketQuantities
          : ticketQuantities // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
    ));
  }
}

/// @nodoc

class _$DecrementTicketImpl implements DecrementTicket {
  const _$DecrementTicketImpl({required this.eventId, required final Map<String, int> ticketQuantities})
      : _ticketQuantities = ticketQuantities;

  @override
  final String eventId;
  final Map<String, int> _ticketQuantities;
  @override
  Map<String, int> get ticketQuantities {
    if (_ticketQuantities is EqualUnmodifiableMapView) return _ticketQuantities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_ticketQuantities);
  }

  @override
  String toString() {
    return 'YourEvent.decrementTicket(eventId: $eventId, ticketQuantities: $ticketQuantities)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DecrementTicketImpl &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            const DeepCollectionEquality().equals(other._ticketQuantities, _ticketQuantities));
  }

  @override
  int get hashCode => Object.hash(runtimeType, eventId, const DeepCollectionEquality().hash(_ticketQuantities));

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DecrementTicketImplCopyWith<_$DecrementTicketImpl> get copyWith =>
      __$$DecrementTicketImplCopyWithImpl<_$DecrementTicketImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
    required TResult Function(String eventId) getOrderSummary,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) incrementTicket,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) decrementTicket,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketApple,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketCard,
    required TResult Function(String paymentId) getOrderDetails,
    required TResult Function() getUserTickets,
  }) {
    return decrementTicket(eventId, ticketQuantities);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
    TResult? Function(String eventId)? getOrderSummary,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult? Function(String paymentId)? getOrderDetails,
    TResult? Function()? getUserTickets,
  }) {
    return decrementTicket?.call(eventId, ticketQuantities);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    TResult Function(String eventId)? getOrderSummary,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult Function(String paymentId)? getOrderDetails,
    TResult Function()? getUserTickets,
    required TResult orElse(),
  }) {
    if (decrementTicket != null) {
      return decrementTicket(eventId, ticketQuantities);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
    required TResult Function(GetOrderSummary value) getOrderSummary,
    required TResult Function(IncrementTicket value) incrementTicket,
    required TResult Function(DecrementTicket value) decrementTicket,
    required TResult Function(PurchaseTicketApple value) purchaseTicketApple,
    required TResult Function(PurchaseTicketCard value) purchaseTicketCard,
    required TResult Function(GetOrderDetails value) getOrderDetails,
    required TResult Function(GetUserTickets value) getUserTickets,
  }) {
    return decrementTicket(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
    TResult? Function(GetOrderSummary value)? getOrderSummary,
    TResult? Function(IncrementTicket value)? incrementTicket,
    TResult? Function(DecrementTicket value)? decrementTicket,
    TResult? Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult? Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult? Function(GetOrderDetails value)? getOrderDetails,
    TResult? Function(GetUserTickets value)? getUserTickets,
  }) {
    return decrementTicket?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    TResult Function(GetOrderSummary value)? getOrderSummary,
    TResult Function(IncrementTicket value)? incrementTicket,
    TResult Function(DecrementTicket value)? decrementTicket,
    TResult Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult Function(GetOrderDetails value)? getOrderDetails,
    TResult Function(GetUserTickets value)? getUserTickets,
    required TResult orElse(),
  }) {
    if (decrementTicket != null) {
      return decrementTicket(this);
    }
    return orElse();
  }
}

abstract class DecrementTicket implements YourEvent {
  const factory DecrementTicket({required final String eventId, required final Map<String, int> ticketQuantities}) =
      _$DecrementTicketImpl;

  String get eventId;
  Map<String, int> get ticketQuantities;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DecrementTicketImplCopyWith<_$DecrementTicketImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PurchaseTicketAppleImplCopyWith<$Res> {
  factory _$$PurchaseTicketAppleImplCopyWith(
          _$PurchaseTicketAppleImpl value, $Res Function(_$PurchaseTicketAppleImpl) then) =
      __$$PurchaseTicketAppleImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Map<String, int> ticketQuantities, PaymentType type});
}

/// @nodoc
class __$$PurchaseTicketAppleImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$PurchaseTicketAppleImpl>
    implements _$$PurchaseTicketAppleImplCopyWith<$Res> {
  __$$PurchaseTicketAppleImplCopyWithImpl(
      _$PurchaseTicketAppleImpl _value, $Res Function(_$PurchaseTicketAppleImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ticketQuantities = null,
    Object? type = null,
  }) {
    return _then(_$PurchaseTicketAppleImpl(
      ticketQuantities: null == ticketQuantities
          ? _value._ticketQuantities
          : ticketQuantities // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PaymentType,
    ));
  }
}

/// @nodoc

class _$PurchaseTicketAppleImpl implements PurchaseTicketApple {
  const _$PurchaseTicketAppleImpl({required final Map<String, int> ticketQuantities, required this.type})
      : _ticketQuantities = ticketQuantities;

  final Map<String, int> _ticketQuantities;
  @override
  Map<String, int> get ticketQuantities {
    if (_ticketQuantities is EqualUnmodifiableMapView) return _ticketQuantities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_ticketQuantities);
  }

  @override
  final PaymentType type;

  @override
  String toString() {
    return 'YourEvent.purchaseTicketApple(ticketQuantities: $ticketQuantities, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PurchaseTicketAppleImpl &&
            const DeepCollectionEquality().equals(other._ticketQuantities, _ticketQuantities) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, const DeepCollectionEquality().hash(_ticketQuantities), type);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PurchaseTicketAppleImplCopyWith<_$PurchaseTicketAppleImpl> get copyWith =>
      __$$PurchaseTicketAppleImplCopyWithImpl<_$PurchaseTicketAppleImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
    required TResult Function(String eventId) getOrderSummary,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) incrementTicket,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) decrementTicket,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketApple,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketCard,
    required TResult Function(String paymentId) getOrderDetails,
    required TResult Function() getUserTickets,
  }) {
    return purchaseTicketApple(ticketQuantities, type);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
    TResult? Function(String eventId)? getOrderSummary,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult? Function(String paymentId)? getOrderDetails,
    TResult? Function()? getUserTickets,
  }) {
    return purchaseTicketApple?.call(ticketQuantities, type);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    TResult Function(String eventId)? getOrderSummary,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult Function(String paymentId)? getOrderDetails,
    TResult Function()? getUserTickets,
    required TResult orElse(),
  }) {
    if (purchaseTicketApple != null) {
      return purchaseTicketApple(ticketQuantities, type);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
    required TResult Function(GetOrderSummary value) getOrderSummary,
    required TResult Function(IncrementTicket value) incrementTicket,
    required TResult Function(DecrementTicket value) decrementTicket,
    required TResult Function(PurchaseTicketApple value) purchaseTicketApple,
    required TResult Function(PurchaseTicketCard value) purchaseTicketCard,
    required TResult Function(GetOrderDetails value) getOrderDetails,
    required TResult Function(GetUserTickets value) getUserTickets,
  }) {
    return purchaseTicketApple(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
    TResult? Function(GetOrderSummary value)? getOrderSummary,
    TResult? Function(IncrementTicket value)? incrementTicket,
    TResult? Function(DecrementTicket value)? decrementTicket,
    TResult? Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult? Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult? Function(GetOrderDetails value)? getOrderDetails,
    TResult? Function(GetUserTickets value)? getUserTickets,
  }) {
    return purchaseTicketApple?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    TResult Function(GetOrderSummary value)? getOrderSummary,
    TResult Function(IncrementTicket value)? incrementTicket,
    TResult Function(DecrementTicket value)? decrementTicket,
    TResult Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult Function(GetOrderDetails value)? getOrderDetails,
    TResult Function(GetUserTickets value)? getUserTickets,
    required TResult orElse(),
  }) {
    if (purchaseTicketApple != null) {
      return purchaseTicketApple(this);
    }
    return orElse();
  }
}

abstract class PurchaseTicketApple implements YourEvent {
  const factory PurchaseTicketApple(
      {required final Map<String, int> ticketQuantities, required final PaymentType type}) = _$PurchaseTicketAppleImpl;

  Map<String, int> get ticketQuantities;
  PaymentType get type;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PurchaseTicketAppleImplCopyWith<_$PurchaseTicketAppleImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PurchaseTicketCardImplCopyWith<$Res> {
  factory _$$PurchaseTicketCardImplCopyWith(
          _$PurchaseTicketCardImpl value, $Res Function(_$PurchaseTicketCardImpl) then) =
      __$$PurchaseTicketCardImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Map<String, int> ticketQuantities, PaymentType type});
}

/// @nodoc
class __$$PurchaseTicketCardImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$PurchaseTicketCardImpl>
    implements _$$PurchaseTicketCardImplCopyWith<$Res> {
  __$$PurchaseTicketCardImplCopyWithImpl(_$PurchaseTicketCardImpl _value, $Res Function(_$PurchaseTicketCardImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ticketQuantities = null,
    Object? type = null,
  }) {
    return _then(_$PurchaseTicketCardImpl(
      ticketQuantities: null == ticketQuantities
          ? _value._ticketQuantities
          : ticketQuantities // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as PaymentType,
    ));
  }
}

/// @nodoc

class _$PurchaseTicketCardImpl implements PurchaseTicketCard {
  const _$PurchaseTicketCardImpl({required final Map<String, int> ticketQuantities, required this.type})
      : _ticketQuantities = ticketQuantities;

  final Map<String, int> _ticketQuantities;
  @override
  Map<String, int> get ticketQuantities {
    if (_ticketQuantities is EqualUnmodifiableMapView) return _ticketQuantities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_ticketQuantities);
  }

  @override
  final PaymentType type;

  @override
  String toString() {
    return 'YourEvent.purchaseTicketCard(ticketQuantities: $ticketQuantities, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PurchaseTicketCardImpl &&
            const DeepCollectionEquality().equals(other._ticketQuantities, _ticketQuantities) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, const DeepCollectionEquality().hash(_ticketQuantities), type);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PurchaseTicketCardImplCopyWith<_$PurchaseTicketCardImpl> get copyWith =>
      __$$PurchaseTicketCardImplCopyWithImpl<_$PurchaseTicketCardImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
    required TResult Function(String eventId) getOrderSummary,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) incrementTicket,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) decrementTicket,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketApple,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketCard,
    required TResult Function(String paymentId) getOrderDetails,
    required TResult Function() getUserTickets,
  }) {
    return purchaseTicketCard(ticketQuantities, type);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
    TResult? Function(String eventId)? getOrderSummary,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult? Function(String paymentId)? getOrderDetails,
    TResult? Function()? getUserTickets,
  }) {
    return purchaseTicketCard?.call(ticketQuantities, type);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    TResult Function(String eventId)? getOrderSummary,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult Function(String paymentId)? getOrderDetails,
    TResult Function()? getUserTickets,
    required TResult orElse(),
  }) {
    if (purchaseTicketCard != null) {
      return purchaseTicketCard(ticketQuantities, type);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
    required TResult Function(GetOrderSummary value) getOrderSummary,
    required TResult Function(IncrementTicket value) incrementTicket,
    required TResult Function(DecrementTicket value) decrementTicket,
    required TResult Function(PurchaseTicketApple value) purchaseTicketApple,
    required TResult Function(PurchaseTicketCard value) purchaseTicketCard,
    required TResult Function(GetOrderDetails value) getOrderDetails,
    required TResult Function(GetUserTickets value) getUserTickets,
  }) {
    return purchaseTicketCard(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
    TResult? Function(GetOrderSummary value)? getOrderSummary,
    TResult? Function(IncrementTicket value)? incrementTicket,
    TResult? Function(DecrementTicket value)? decrementTicket,
    TResult? Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult? Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult? Function(GetOrderDetails value)? getOrderDetails,
    TResult? Function(GetUserTickets value)? getUserTickets,
  }) {
    return purchaseTicketCard?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    TResult Function(GetOrderSummary value)? getOrderSummary,
    TResult Function(IncrementTicket value)? incrementTicket,
    TResult Function(DecrementTicket value)? decrementTicket,
    TResult Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult Function(GetOrderDetails value)? getOrderDetails,
    TResult Function(GetUserTickets value)? getUserTickets,
    required TResult orElse(),
  }) {
    if (purchaseTicketCard != null) {
      return purchaseTicketCard(this);
    }
    return orElse();
  }
}

abstract class PurchaseTicketCard implements YourEvent {
  const factory PurchaseTicketCard(
      {required final Map<String, int> ticketQuantities, required final PaymentType type}) = _$PurchaseTicketCardImpl;

  Map<String, int> get ticketQuantities;
  PaymentType get type;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PurchaseTicketCardImplCopyWith<_$PurchaseTicketCardImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetOrderDetailsImplCopyWith<$Res> {
  factory _$$GetOrderDetailsImplCopyWith(_$GetOrderDetailsImpl value, $Res Function(_$GetOrderDetailsImpl) then) =
      __$$GetOrderDetailsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String paymentId});
}

/// @nodoc
class __$$GetOrderDetailsImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$GetOrderDetailsImpl>
    implements _$$GetOrderDetailsImplCopyWith<$Res> {
  __$$GetOrderDetailsImplCopyWithImpl(_$GetOrderDetailsImpl _value, $Res Function(_$GetOrderDetailsImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentId = null,
  }) {
    return _then(_$GetOrderDetailsImpl(
      paymentId: null == paymentId
          ? _value.paymentId
          : paymentId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetOrderDetailsImpl implements GetOrderDetails {
  const _$GetOrderDetailsImpl({required this.paymentId});

  @override
  final String paymentId;

  @override
  String toString() {
    return 'YourEvent.getOrderDetails(paymentId: $paymentId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetOrderDetailsImpl &&
            (identical(other.paymentId, paymentId) || other.paymentId == paymentId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, paymentId);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetOrderDetailsImplCopyWith<_$GetOrderDetailsImpl> get copyWith =>
      __$$GetOrderDetailsImplCopyWithImpl<_$GetOrderDetailsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
    required TResult Function(String eventId) getOrderSummary,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) incrementTicket,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) decrementTicket,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketApple,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketCard,
    required TResult Function(String paymentId) getOrderDetails,
    required TResult Function() getUserTickets,
  }) {
    return getOrderDetails(paymentId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
    TResult? Function(String eventId)? getOrderSummary,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult? Function(String paymentId)? getOrderDetails,
    TResult? Function()? getUserTickets,
  }) {
    return getOrderDetails?.call(paymentId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    TResult Function(String eventId)? getOrderSummary,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult Function(String paymentId)? getOrderDetails,
    TResult Function()? getUserTickets,
    required TResult orElse(),
  }) {
    if (getOrderDetails != null) {
      return getOrderDetails(paymentId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
    required TResult Function(GetOrderSummary value) getOrderSummary,
    required TResult Function(IncrementTicket value) incrementTicket,
    required TResult Function(DecrementTicket value) decrementTicket,
    required TResult Function(PurchaseTicketApple value) purchaseTicketApple,
    required TResult Function(PurchaseTicketCard value) purchaseTicketCard,
    required TResult Function(GetOrderDetails value) getOrderDetails,
    required TResult Function(GetUserTickets value) getUserTickets,
  }) {
    return getOrderDetails(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
    TResult? Function(GetOrderSummary value)? getOrderSummary,
    TResult? Function(IncrementTicket value)? incrementTicket,
    TResult? Function(DecrementTicket value)? decrementTicket,
    TResult? Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult? Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult? Function(GetOrderDetails value)? getOrderDetails,
    TResult? Function(GetUserTickets value)? getUserTickets,
  }) {
    return getOrderDetails?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    TResult Function(GetOrderSummary value)? getOrderSummary,
    TResult Function(IncrementTicket value)? incrementTicket,
    TResult Function(DecrementTicket value)? decrementTicket,
    TResult Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult Function(GetOrderDetails value)? getOrderDetails,
    TResult Function(GetUserTickets value)? getUserTickets,
    required TResult orElse(),
  }) {
    if (getOrderDetails != null) {
      return getOrderDetails(this);
    }
    return orElse();
  }
}

abstract class GetOrderDetails implements YourEvent {
  const factory GetOrderDetails({required final String paymentId}) = _$GetOrderDetailsImpl;

  String get paymentId;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetOrderDetailsImplCopyWith<_$GetOrderDetailsImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetUserTicketsImplCopyWith<$Res> {
  factory _$$GetUserTicketsImplCopyWith(_$GetUserTicketsImpl value, $Res Function(_$GetUserTicketsImpl) then) =
      __$$GetUserTicketsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetUserTicketsImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$GetUserTicketsImpl>
    implements _$$GetUserTicketsImplCopyWith<$Res> {
  __$$GetUserTicketsImplCopyWithImpl(_$GetUserTicketsImpl _value, $Res Function(_$GetUserTicketsImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetUserTicketsImpl implements GetUserTickets {
  const _$GetUserTicketsImpl();

  @override
  String toString() {
    return 'YourEvent.getUserTickets()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _$GetUserTicketsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
    required TResult Function(String eventId) getOrderSummary,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) incrementTicket,
    required TResult Function(String eventId, Map<String, int> ticketQuantities) decrementTicket,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketApple,
    required TResult Function(Map<String, int> ticketQuantities, PaymentType type) purchaseTicketCard,
    required TResult Function(String paymentId) getOrderDetails,
    required TResult Function() getUserTickets,
  }) {
    return getUserTickets();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
    TResult? Function(String eventId)? getOrderSummary,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult? Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult? Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult? Function(String paymentId)? getOrderDetails,
    TResult? Function()? getUserTickets,
  }) {
    return getUserTickets?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    TResult Function(String eventId)? getOrderSummary,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? incrementTicket,
    TResult Function(String eventId, Map<String, int> ticketQuantities)? decrementTicket,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketApple,
    TResult Function(Map<String, int> ticketQuantities, PaymentType type)? purchaseTicketCard,
    TResult Function(String paymentId)? getOrderDetails,
    TResult Function()? getUserTickets,
    required TResult orElse(),
  }) {
    if (getUserTickets != null) {
      return getUserTickets();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
    required TResult Function(GetOrderSummary value) getOrderSummary,
    required TResult Function(IncrementTicket value) incrementTicket,
    required TResult Function(DecrementTicket value) decrementTicket,
    required TResult Function(PurchaseTicketApple value) purchaseTicketApple,
    required TResult Function(PurchaseTicketCard value) purchaseTicketCard,
    required TResult Function(GetOrderDetails value) getOrderDetails,
    required TResult Function(GetUserTickets value) getUserTickets,
  }) {
    return getUserTickets(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
    TResult? Function(GetOrderSummary value)? getOrderSummary,
    TResult? Function(IncrementTicket value)? incrementTicket,
    TResult? Function(DecrementTicket value)? decrementTicket,
    TResult? Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult? Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult? Function(GetOrderDetails value)? getOrderDetails,
    TResult? Function(GetUserTickets value)? getUserTickets,
  }) {
    return getUserTickets?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    TResult Function(GetOrderSummary value)? getOrderSummary,
    TResult Function(IncrementTicket value)? incrementTicket,
    TResult Function(DecrementTicket value)? decrementTicket,
    TResult Function(PurchaseTicketApple value)? purchaseTicketApple,
    TResult Function(PurchaseTicketCard value)? purchaseTicketCard,
    TResult Function(GetOrderDetails value)? getOrderDetails,
    TResult Function(GetUserTickets value)? getUserTickets,
    required TResult orElse(),
  }) {
    if (getUserTickets != null) {
      return getUserTickets(this);
    }
    return orElse();
  }
}

abstract class GetUserTickets implements YourEvent {
  const factory GetUserTickets() = _$GetUserTicketsImpl;
}

/// @nodoc
mixin _$YourEventState {
  YourEventStatus get status => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;
  List<UserEventModel>? get userEventModel => throw _privateConstructorUsedError;
  UserEventModel? get eventDetails => throw _privateConstructorUsedError;
  OrderSummaryModel? get orderSummary => throw _privateConstructorUsedError;
  PaymentModel? get paymentModel => throw _privateConstructorUsedError;
  OrderDetails? get orderDetails => throw _privateConstructorUsedError;
  List<PaidTicket>? get paidTickets => throw _privateConstructorUsedError;

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $YourEventStateCopyWith<YourEventState> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $YourEventStateCopyWith<$Res> {
  factory $YourEventStateCopyWith(YourEventState value, $Res Function(YourEventState) then) =
      _$YourEventStateCopyWithImpl<$Res, YourEventState>;
  @useResult
  $Res call(
      {YourEventStatus status,
      String errorMessage,
      List<UserEventModel>? userEventModel,
      UserEventModel? eventDetails,
      OrderSummaryModel? orderSummary,
      PaymentModel? paymentModel,
      OrderDetails? orderDetails,
      List<PaidTicket>? paidTickets});

  $UserEventModelCopyWith<$Res>? get eventDetails;
  $OrderSummaryModelCopyWith<$Res>? get orderSummary;
  $PaymentModelCopyWith<$Res>? get paymentModel;
  $OrderDetailsCopyWith<$Res>? get orderDetails;
}

/// @nodoc
class _$YourEventStateCopyWithImpl<$Res, $Val extends YourEventState> implements $YourEventStateCopyWith<$Res> {
  _$YourEventStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? errorMessage = null,
    Object? userEventModel = freezed,
    Object? eventDetails = freezed,
    Object? orderSummary = freezed,
    Object? paymentModel = freezed,
    Object? orderDetails = freezed,
    Object? paidTickets = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as YourEventStatus,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      userEventModel: freezed == userEventModel
          ? _value.userEventModel
          : userEventModel // ignore: cast_nullable_to_non_nullable
              as List<UserEventModel>?,
      eventDetails: freezed == eventDetails
          ? _value.eventDetails
          : eventDetails // ignore: cast_nullable_to_non_nullable
              as UserEventModel?,
      orderSummary: freezed == orderSummary
          ? _value.orderSummary
          : orderSummary // ignore: cast_nullable_to_non_nullable
              as OrderSummaryModel?,
      paymentModel: freezed == paymentModel
          ? _value.paymentModel
          : paymentModel // ignore: cast_nullable_to_non_nullable
              as PaymentModel?,
      orderDetails: freezed == orderDetails
          ? _value.orderDetails
          : orderDetails // ignore: cast_nullable_to_non_nullable
              as OrderDetails?,
      paidTickets: freezed == paidTickets
          ? _value.paidTickets
          : paidTickets // ignore: cast_nullable_to_non_nullable
              as List<PaidTicket>?,
    ) as $Val);
  }

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEventModelCopyWith<$Res>? get eventDetails {
    if (_value.eventDetails == null) {
      return null;
    }

    return $UserEventModelCopyWith<$Res>(_value.eventDetails!, (value) {
      return _then(_value.copyWith(eventDetails: value) as $Val);
    });
  }

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OrderSummaryModelCopyWith<$Res>? get orderSummary {
    if (_value.orderSummary == null) {
      return null;
    }

    return $OrderSummaryModelCopyWith<$Res>(_value.orderSummary!, (value) {
      return _then(_value.copyWith(orderSummary: value) as $Val);
    });
  }

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PaymentModelCopyWith<$Res>? get paymentModel {
    if (_value.paymentModel == null) {
      return null;
    }

    return $PaymentModelCopyWith<$Res>(_value.paymentModel!, (value) {
      return _then(_value.copyWith(paymentModel: value) as $Val);
    });
  }

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OrderDetailsCopyWith<$Res>? get orderDetails {
    if (_value.orderDetails == null) {
      return null;
    }

    return $OrderDetailsCopyWith<$Res>(_value.orderDetails!, (value) {
      return _then(_value.copyWith(orderDetails: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$YourEventStateImplCopyWith<$Res> implements $YourEventStateCopyWith<$Res> {
  factory _$$YourEventStateImplCopyWith(_$YourEventStateImpl value, $Res Function(_$YourEventStateImpl) then) =
      __$$YourEventStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {YourEventStatus status,
      String errorMessage,
      List<UserEventModel>? userEventModel,
      UserEventModel? eventDetails,
      OrderSummaryModel? orderSummary,
      PaymentModel? paymentModel,
      OrderDetails? orderDetails,
      List<PaidTicket>? paidTickets});

  @override
  $UserEventModelCopyWith<$Res>? get eventDetails;
  @override
  $OrderSummaryModelCopyWith<$Res>? get orderSummary;
  @override
  $PaymentModelCopyWith<$Res>? get paymentModel;
  @override
  $OrderDetailsCopyWith<$Res>? get orderDetails;
}

/// @nodoc
class __$$YourEventStateImplCopyWithImpl<$Res> extends _$YourEventStateCopyWithImpl<$Res, _$YourEventStateImpl>
    implements _$$YourEventStateImplCopyWith<$Res> {
  __$$YourEventStateImplCopyWithImpl(_$YourEventStateImpl _value, $Res Function(_$YourEventStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? errorMessage = null,
    Object? userEventModel = freezed,
    Object? eventDetails = freezed,
    Object? orderSummary = freezed,
    Object? paymentModel = freezed,
    Object? orderDetails = freezed,
    Object? paidTickets = freezed,
  }) {
    return _then(_$YourEventStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as YourEventStatus,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      userEventModel: freezed == userEventModel
          ? _value._userEventModel
          : userEventModel // ignore: cast_nullable_to_non_nullable
              as List<UserEventModel>?,
      eventDetails: freezed == eventDetails
          ? _value.eventDetails
          : eventDetails // ignore: cast_nullable_to_non_nullable
              as UserEventModel?,
      orderSummary: freezed == orderSummary
          ? _value.orderSummary
          : orderSummary // ignore: cast_nullable_to_non_nullable
              as OrderSummaryModel?,
      paymentModel: freezed == paymentModel
          ? _value.paymentModel
          : paymentModel // ignore: cast_nullable_to_non_nullable
              as PaymentModel?,
      orderDetails: freezed == orderDetails
          ? _value.orderDetails
          : orderDetails // ignore: cast_nullable_to_non_nullable
              as OrderDetails?,
      paidTickets: freezed == paidTickets
          ? _value._paidTickets
          : paidTickets // ignore: cast_nullable_to_non_nullable
              as List<PaidTicket>?,
    ));
  }
}

/// @nodoc

class _$YourEventStateImpl implements _YourEventState {
  const _$YourEventStateImpl(
      {this.status = YourEventStatus.initial,
      this.errorMessage = '',
      final List<UserEventModel>? userEventModel,
      this.eventDetails,
      this.orderSummary,
      this.paymentModel,
      this.orderDetails,
      final List<PaidTicket>? paidTickets})
      : _userEventModel = userEventModel,
        _paidTickets = paidTickets;

  @override
  @JsonKey()
  final YourEventStatus status;
  @override
  @JsonKey()
  final String errorMessage;
  final List<UserEventModel>? _userEventModel;
  @override
  List<UserEventModel>? get userEventModel {
    final value = _userEventModel;
    if (value == null) return null;
    if (_userEventModel is EqualUnmodifiableListView) return _userEventModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final UserEventModel? eventDetails;
  @override
  final OrderSummaryModel? orderSummary;
  @override
  final PaymentModel? paymentModel;
  @override
  final OrderDetails? orderDetails;
  final List<PaidTicket>? _paidTickets;
  @override
  List<PaidTicket>? get paidTickets {
    final value = _paidTickets;
    if (value == null) return null;
    if (_paidTickets is EqualUnmodifiableListView) return _paidTickets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'YourEventState(status: $status, errorMessage: $errorMessage, userEventModel: $userEventModel, eventDetails: $eventDetails, orderSummary: $orderSummary, paymentModel: $paymentModel, orderDetails: $orderDetails, paidTickets: $paidTickets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$YourEventStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage) &&
            const DeepCollectionEquality().equals(other._userEventModel, _userEventModel) &&
            (identical(other.eventDetails, eventDetails) || other.eventDetails == eventDetails) &&
            (identical(other.orderSummary, orderSummary) || other.orderSummary == orderSummary) &&
            (identical(other.paymentModel, paymentModel) || other.paymentModel == paymentModel) &&
            (identical(other.orderDetails, orderDetails) || other.orderDetails == orderDetails) &&
            const DeepCollectionEquality().equals(other._paidTickets, _paidTickets));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      errorMessage,
      const DeepCollectionEquality().hash(_userEventModel),
      eventDetails,
      orderSummary,
      paymentModel,
      orderDetails,
      const DeepCollectionEquality().hash(_paidTickets));

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$YourEventStateImplCopyWith<_$YourEventStateImpl> get copyWith =>
      __$$YourEventStateImplCopyWithImpl<_$YourEventStateImpl>(this, _$identity);
}

abstract class _YourEventState implements YourEventState {
  const factory _YourEventState(
      {final YourEventStatus status,
      final String errorMessage,
      final List<UserEventModel>? userEventModel,
      final UserEventModel? eventDetails,
      final OrderSummaryModel? orderSummary,
      final PaymentModel? paymentModel,
      final OrderDetails? orderDetails,
      final List<PaidTicket>? paidTickets}) = _$YourEventStateImpl;

  @override
  YourEventStatus get status;
  @override
  String get errorMessage;
  @override
  List<UserEventModel>? get userEventModel;
  @override
  UserEventModel? get eventDetails;
  @override
  OrderSummaryModel? get orderSummary;
  @override
  PaymentModel? get paymentModel;
  @override
  OrderDetails? get orderDetails;
  @override
  List<PaidTicket>? get paidTickets;

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$YourEventStateImplCopyWith<_$YourEventStateImpl> get copyWith => throw _privateConstructorUsedError;
}
