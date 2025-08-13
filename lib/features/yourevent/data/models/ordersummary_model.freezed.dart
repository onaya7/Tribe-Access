// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ordersummary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

OrderSummaryModel _$OrderSummaryModelFromJson(Map<String, dynamic> json) {
  return _OrderSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$OrderSummaryModel {
  @JsonKey(name: 'event')
  Event? get event => throw _privateConstructorUsedError;
  @JsonKey(name: 'tickets')
  List<Ticket>? get tickets => throw _privateConstructorUsedError;
  @JsonKey(name: 'subtotal')
  int? get subtotal => throw _privateConstructorUsedError;
  @JsonKey(name: 'fees')
  int? get fees => throw _privateConstructorUsedError;
  @JsonKey(name: 'total')
  int? get total => throw _privateConstructorUsedError;

  /// Serializes this OrderSummaryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OrderSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderSummaryModelCopyWith<OrderSummaryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderSummaryModelCopyWith<$Res> {
  factory $OrderSummaryModelCopyWith(
    OrderSummaryModel value,
    $Res Function(OrderSummaryModel) then,
  ) = _$OrderSummaryModelCopyWithImpl<$Res, OrderSummaryModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'event') Event? event,
    @JsonKey(name: 'tickets') List<Ticket>? tickets,
    @JsonKey(name: 'subtotal') int? subtotal,
    @JsonKey(name: 'fees') int? fees,
    @JsonKey(name: 'total') int? total,
  });

  $EventCopyWith<$Res>? get event;
}

/// @nodoc
class _$OrderSummaryModelCopyWithImpl<$Res, $Val extends OrderSummaryModel>
    implements $OrderSummaryModelCopyWith<$Res> {
  _$OrderSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? event = freezed,
    Object? tickets = freezed,
    Object? subtotal = freezed,
    Object? fees = freezed,
    Object? total = freezed,
  }) {
    return _then(
      _value.copyWith(
            event: freezed == event
                ? _value.event
                : event // ignore: cast_nullable_to_non_nullable
                      as Event?,
            tickets: freezed == tickets
                ? _value.tickets
                : tickets // ignore: cast_nullable_to_non_nullable
                      as List<Ticket>?,
            subtotal: freezed == subtotal
                ? _value.subtotal
                : subtotal // ignore: cast_nullable_to_non_nullable
                      as int?,
            fees: freezed == fees
                ? _value.fees
                : fees // ignore: cast_nullable_to_non_nullable
                      as int?,
            total: freezed == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }

  /// Create a copy of OrderSummaryModel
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
abstract class _$$OrderSummaryModelImplCopyWith<$Res>
    implements $OrderSummaryModelCopyWith<$Res> {
  factory _$$OrderSummaryModelImplCopyWith(
    _$OrderSummaryModelImpl value,
    $Res Function(_$OrderSummaryModelImpl) then,
  ) = __$$OrderSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'event') Event? event,
    @JsonKey(name: 'tickets') List<Ticket>? tickets,
    @JsonKey(name: 'subtotal') int? subtotal,
    @JsonKey(name: 'fees') int? fees,
    @JsonKey(name: 'total') int? total,
  });

  @override
  $EventCopyWith<$Res>? get event;
}

/// @nodoc
class __$$OrderSummaryModelImplCopyWithImpl<$Res>
    extends _$OrderSummaryModelCopyWithImpl<$Res, _$OrderSummaryModelImpl>
    implements _$$OrderSummaryModelImplCopyWith<$Res> {
  __$$OrderSummaryModelImplCopyWithImpl(
    _$OrderSummaryModelImpl _value,
    $Res Function(_$OrderSummaryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of OrderSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? event = freezed,
    Object? tickets = freezed,
    Object? subtotal = freezed,
    Object? fees = freezed,
    Object? total = freezed,
  }) {
    return _then(
      _$OrderSummaryModelImpl(
        event: freezed == event
            ? _value.event
            : event // ignore: cast_nullable_to_non_nullable
                  as Event?,
        tickets: freezed == tickets
            ? _value._tickets
            : tickets // ignore: cast_nullable_to_non_nullable
                  as List<Ticket>?,
        subtotal: freezed == subtotal
            ? _value.subtotal
            : subtotal // ignore: cast_nullable_to_non_nullable
                  as int?,
        fees: freezed == fees
            ? _value.fees
            : fees // ignore: cast_nullable_to_non_nullable
                  as int?,
        total: freezed == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderSummaryModelImpl implements _OrderSummaryModel {
  const _$OrderSummaryModelImpl({
    @JsonKey(name: 'event') this.event,
    @JsonKey(name: 'tickets') final List<Ticket>? tickets,
    @JsonKey(name: 'subtotal') this.subtotal,
    @JsonKey(name: 'fees') this.fees,
    @JsonKey(name: 'total') this.total,
  }) : _tickets = tickets;

  factory _$OrderSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderSummaryModelImplFromJson(json);

  @override
  @JsonKey(name: 'event')
  final Event? event;
  final List<Ticket>? _tickets;
  @override
  @JsonKey(name: 'tickets')
  List<Ticket>? get tickets {
    final value = _tickets;
    if (value == null) return null;
    if (_tickets is EqualUnmodifiableListView) return _tickets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'subtotal')
  final int? subtotal;
  @override
  @JsonKey(name: 'fees')
  final int? fees;
  @override
  @JsonKey(name: 'total')
  final int? total;

  @override
  String toString() {
    return 'OrderSummaryModel(event: $event, tickets: $tickets, subtotal: $subtotal, fees: $fees, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderSummaryModelImpl &&
            (identical(other.event, event) || other.event == event) &&
            const DeepCollectionEquality().equals(other._tickets, _tickets) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.fees, fees) || other.fees == fees) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    event,
    const DeepCollectionEquality().hash(_tickets),
    subtotal,
    fees,
    total,
  );

  /// Create a copy of OrderSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderSummaryModelImplCopyWith<_$OrderSummaryModelImpl> get copyWith =>
      __$$OrderSummaryModelImplCopyWithImpl<_$OrderSummaryModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderSummaryModelImplToJson(this);
  }
}

abstract class _OrderSummaryModel implements OrderSummaryModel {
  const factory _OrderSummaryModel({
    @JsonKey(name: 'event') final Event? event,
    @JsonKey(name: 'tickets') final List<Ticket>? tickets,
    @JsonKey(name: 'subtotal') final int? subtotal,
    @JsonKey(name: 'fees') final int? fees,
    @JsonKey(name: 'total') final int? total,
  }) = _$OrderSummaryModelImpl;

  factory _OrderSummaryModel.fromJson(Map<String, dynamic> json) =
      _$OrderSummaryModelImpl.fromJson;

  @override
  @JsonKey(name: 'event')
  Event? get event;
  @override
  @JsonKey(name: 'tickets')
  List<Ticket>? get tickets;
  @override
  @JsonKey(name: 'subtotal')
  int? get subtotal;
  @override
  @JsonKey(name: 'fees')
  int? get fees;
  @override
  @JsonKey(name: 'total')
  int? get total;

  /// Create a copy of OrderSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderSummaryModelImplCopyWith<_$OrderSummaryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Event _$EventFromJson(Map<String, dynamic> json) {
  return _Event.fromJson(json);
}

/// @nodoc
mixin _$Event {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'title')
  String? get title => throw _privateConstructorUsedError;
  @JsonKey(name: 'description')
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'date')
  Date? get date => throw _privateConstructorUsedError;
  @JsonKey(name: 'address')
  String? get address => throw _privateConstructorUsedError;
  @JsonKey(name: 'currency')
  String? get currency => throw _privateConstructorUsedError;

  /// Serializes this Event to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventCopyWith<Event> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventCopyWith<$Res> {
  factory $EventCopyWith(Event value, $Res Function(Event) then) =
      _$EventCopyWithImpl<$Res, Event>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'date') Date? date,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'currency') String? currency,
  });

  $DateCopyWith<$Res>? get date;
}

/// @nodoc
class _$EventCopyWithImpl<$Res, $Val extends Event>
    implements $EventCopyWith<$Res> {
  _$EventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? date = freezed,
    Object? address = freezed,
    Object? currency = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            date: freezed == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as Date?,
            address: freezed == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DateCopyWith<$Res>? get date {
    if (_value.date == null) {
      return null;
    }

    return $DateCopyWith<$Res>(_value.date!, (value) {
      return _then(_value.copyWith(date: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EventImplCopyWith<$Res> implements $EventCopyWith<$Res> {
  factory _$$EventImplCopyWith(
    _$EventImpl value,
    $Res Function(_$EventImpl) then,
  ) = __$$EventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'date') Date? date,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'currency') String? currency,
  });

  @override
  $DateCopyWith<$Res>? get date;
}

/// @nodoc
class __$$EventImplCopyWithImpl<$Res>
    extends _$EventCopyWithImpl<$Res, _$EventImpl>
    implements _$$EventImplCopyWith<$Res> {
  __$$EventImplCopyWithImpl(
    _$EventImpl _value,
    $Res Function(_$EventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? date = freezed,
    Object? address = freezed,
    Object? currency = freezed,
  }) {
    return _then(
      _$EventImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as Date?,
        address: freezed == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EventImpl implements _Event {
  const _$EventImpl({
    @JsonKey(name: 'id') this.id,
    @JsonKey(name: 'title') this.title,
    @JsonKey(name: 'description') this.description,
    @JsonKey(name: 'date') this.date,
    @JsonKey(name: 'address') this.address,
    @JsonKey(name: 'currency') this.currency,
  });

  factory _$EventImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'title')
  final String? title;
  @override
  @JsonKey(name: 'description')
  final String? description;
  @override
  @JsonKey(name: 'date')
  final Date? date;
  @override
  @JsonKey(name: 'address')
  final String? address;
  @override
  @JsonKey(name: 'currency')
  final String? currency;

  @override
  String toString() {
    return 'Event(id: $id, title: $title, description: $description, date: $date, address: $address, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, description, date, address, currency);

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventImplCopyWith<_$EventImpl> get copyWith =>
      __$$EventImplCopyWithImpl<_$EventImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventImplToJson(this);
  }
}

abstract class _Event implements Event {
  const factory _Event({
    @JsonKey(name: 'id') final String? id,
    @JsonKey(name: 'title') final String? title,
    @JsonKey(name: 'description') final String? description,
    @JsonKey(name: 'date') final Date? date,
    @JsonKey(name: 'address') final String? address,
    @JsonKey(name: 'currency') final String? currency,
  }) = _$EventImpl;

  factory _Event.fromJson(Map<String, dynamic> json) = _$EventImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  @JsonKey(name: 'title')
  String? get title;
  @override
  @JsonKey(name: 'description')
  String? get description;
  @override
  @JsonKey(name: 'date')
  Date? get date;
  @override
  @JsonKey(name: 'address')
  String? get address;
  @override
  @JsonKey(name: 'currency')
  String? get currency;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventImplCopyWith<_$EventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Date _$DateFromJson(Map<String, dynamic> json) {
  return _Date.fromJson(json);
}

/// @nodoc
mixin _$Date {
  @JsonKey(name: 'start')
  DateTime? get start => throw _privateConstructorUsedError;
  @JsonKey(name: 'end')
  DateTime? get end => throw _privateConstructorUsedError;

  /// Serializes this Date to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Date
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DateCopyWith<Date> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DateCopyWith<$Res> {
  factory $DateCopyWith(Date value, $Res Function(Date) then) =
      _$DateCopyWithImpl<$Res, Date>;
  @useResult
  $Res call({
    @JsonKey(name: 'start') DateTime? start,
    @JsonKey(name: 'end') DateTime? end,
  });
}

/// @nodoc
class _$DateCopyWithImpl<$Res, $Val extends Date>
    implements $DateCopyWith<$Res> {
  _$DateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Date
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? start = freezed, Object? end = freezed}) {
    return _then(
      _value.copyWith(
            start: freezed == start
                ? _value.start
                : start // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            end: freezed == end
                ? _value.end
                : end // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DateImplCopyWith<$Res> implements $DateCopyWith<$Res> {
  factory _$$DateImplCopyWith(
    _$DateImpl value,
    $Res Function(_$DateImpl) then,
  ) = __$$DateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'start') DateTime? start,
    @JsonKey(name: 'end') DateTime? end,
  });
}

/// @nodoc
class __$$DateImplCopyWithImpl<$Res>
    extends _$DateCopyWithImpl<$Res, _$DateImpl>
    implements _$$DateImplCopyWith<$Res> {
  __$$DateImplCopyWithImpl(_$DateImpl _value, $Res Function(_$DateImpl) _then)
    : super(_value, _then);

  /// Create a copy of Date
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? start = freezed, Object? end = freezed}) {
    return _then(
      _$DateImpl(
        start: freezed == start
            ? _value.start
            : start // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        end: freezed == end
            ? _value.end
            : end // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DateImpl implements _Date {
  const _$DateImpl({
    @JsonKey(name: 'start') this.start,
    @JsonKey(name: 'end') this.end,
  });

  factory _$DateImpl.fromJson(Map<String, dynamic> json) =>
      _$$DateImplFromJson(json);

  @override
  @JsonKey(name: 'start')
  final DateTime? start;
  @override
  @JsonKey(name: 'end')
  final DateTime? end;

  @override
  String toString() {
    return 'Date(start: $start, end: $end)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DateImpl &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.end, end) || other.end == end));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, start, end);

  /// Create a copy of Date
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DateImplCopyWith<_$DateImpl> get copyWith =>
      __$$DateImplCopyWithImpl<_$DateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DateImplToJson(this);
  }
}

abstract class _Date implements Date {
  const factory _Date({
    @JsonKey(name: 'start') final DateTime? start,
    @JsonKey(name: 'end') final DateTime? end,
  }) = _$DateImpl;

  factory _Date.fromJson(Map<String, dynamic> json) = _$DateImpl.fromJson;

  @override
  @JsonKey(name: 'start')
  DateTime? get start;
  @override
  @JsonKey(name: 'end')
  DateTime? get end;

  /// Create a copy of Date
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DateImplCopyWith<_$DateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Ticket _$TicketFromJson(Map<String, dynamic> json) {
  return _Ticket.fromJson(json);
}

/// @nodoc
mixin _$Ticket {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'price')
  int? get price => throw _privateConstructorUsedError;
  @JsonKey(name: 'priceWithFees')
  int? get priceWithFees => throw _privateConstructorUsedError;
  @JsonKey(name: 'available')
  int? get available => throw _privateConstructorUsedError;
  @JsonKey(name: 'purchaseLimit')
  int? get purchaseLimit => throw _privateConstructorUsedError;
  @JsonKey(name: 'unlimited')
  bool? get unlimited => throw _privateConstructorUsedError;
  @JsonKey(name: 'requiresApproval')
  bool? get requiresApproval => throw _privateConstructorUsedError;
  @JsonKey(name: 'ticketType')
  String? get ticketType => throw _privateConstructorUsedError;
  @JsonKey(name: 'perks')
  String? get perks => throw _privateConstructorUsedError;
  @JsonKey(name: 'quantity')
  int? get quantity => throw _privateConstructorUsedError;

  /// Serializes this Ticket to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Ticket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TicketCopyWith<Ticket> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TicketCopyWith<$Res> {
  factory $TicketCopyWith(Ticket value, $Res Function(Ticket) then) =
      _$TicketCopyWithImpl<$Res, Ticket>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'price') int? price,
    @JsonKey(name: 'priceWithFees') int? priceWithFees,
    @JsonKey(name: 'available') int? available,
    @JsonKey(name: 'purchaseLimit') int? purchaseLimit,
    @JsonKey(name: 'unlimited') bool? unlimited,
    @JsonKey(name: 'requiresApproval') bool? requiresApproval,
    @JsonKey(name: 'ticketType') String? ticketType,
    @JsonKey(name: 'perks') String? perks,
    @JsonKey(name: 'quantity') int? quantity,
  });
}

/// @nodoc
class _$TicketCopyWithImpl<$Res, $Val extends Ticket>
    implements $TicketCopyWith<$Res> {
  _$TicketCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Ticket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? price = freezed,
    Object? priceWithFees = freezed,
    Object? available = freezed,
    Object? purchaseLimit = freezed,
    Object? unlimited = freezed,
    Object? requiresApproval = freezed,
    Object? ticketType = freezed,
    Object? perks = freezed,
    Object? quantity = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as int?,
            priceWithFees: freezed == priceWithFees
                ? _value.priceWithFees
                : priceWithFees // ignore: cast_nullable_to_non_nullable
                      as int?,
            available: freezed == available
                ? _value.available
                : available // ignore: cast_nullable_to_non_nullable
                      as int?,
            purchaseLimit: freezed == purchaseLimit
                ? _value.purchaseLimit
                : purchaseLimit // ignore: cast_nullable_to_non_nullable
                      as int?,
            unlimited: freezed == unlimited
                ? _value.unlimited
                : unlimited // ignore: cast_nullable_to_non_nullable
                      as bool?,
            requiresApproval: freezed == requiresApproval
                ? _value.requiresApproval
                : requiresApproval // ignore: cast_nullable_to_non_nullable
                      as bool?,
            ticketType: freezed == ticketType
                ? _value.ticketType
                : ticketType // ignore: cast_nullable_to_non_nullable
                      as String?,
            perks: freezed == perks
                ? _value.perks
                : perks // ignore: cast_nullable_to_non_nullable
                      as String?,
            quantity: freezed == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TicketImplCopyWith<$Res> implements $TicketCopyWith<$Res> {
  factory _$$TicketImplCopyWith(
    _$TicketImpl value,
    $Res Function(_$TicketImpl) then,
  ) = __$$TicketImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'price') int? price,
    @JsonKey(name: 'priceWithFees') int? priceWithFees,
    @JsonKey(name: 'available') int? available,
    @JsonKey(name: 'purchaseLimit') int? purchaseLimit,
    @JsonKey(name: 'unlimited') bool? unlimited,
    @JsonKey(name: 'requiresApproval') bool? requiresApproval,
    @JsonKey(name: 'ticketType') String? ticketType,
    @JsonKey(name: 'perks') String? perks,
    @JsonKey(name: 'quantity') int? quantity,
  });
}

/// @nodoc
class __$$TicketImplCopyWithImpl<$Res>
    extends _$TicketCopyWithImpl<$Res, _$TicketImpl>
    implements _$$TicketImplCopyWith<$Res> {
  __$$TicketImplCopyWithImpl(
    _$TicketImpl _value,
    $Res Function(_$TicketImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Ticket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? price = freezed,
    Object? priceWithFees = freezed,
    Object? available = freezed,
    Object? purchaseLimit = freezed,
    Object? unlimited = freezed,
    Object? requiresApproval = freezed,
    Object? ticketType = freezed,
    Object? perks = freezed,
    Object? quantity = freezed,
  }) {
    return _then(
      _$TicketImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as int?,
        priceWithFees: freezed == priceWithFees
            ? _value.priceWithFees
            : priceWithFees // ignore: cast_nullable_to_non_nullable
                  as int?,
        available: freezed == available
            ? _value.available
            : available // ignore: cast_nullable_to_non_nullable
                  as int?,
        purchaseLimit: freezed == purchaseLimit
            ? _value.purchaseLimit
            : purchaseLimit // ignore: cast_nullable_to_non_nullable
                  as int?,
        unlimited: freezed == unlimited
            ? _value.unlimited
            : unlimited // ignore: cast_nullable_to_non_nullable
                  as bool?,
        requiresApproval: freezed == requiresApproval
            ? _value.requiresApproval
            : requiresApproval // ignore: cast_nullable_to_non_nullable
                  as bool?,
        ticketType: freezed == ticketType
            ? _value.ticketType
            : ticketType // ignore: cast_nullable_to_non_nullable
                  as String?,
        perks: freezed == perks
            ? _value.perks
            : perks // ignore: cast_nullable_to_non_nullable
                  as String?,
        quantity: freezed == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TicketImpl implements _Ticket {
  const _$TicketImpl({
    @JsonKey(name: 'id') this.id,
    @JsonKey(name: 'name') this.name,
    @JsonKey(name: 'price') this.price,
    @JsonKey(name: 'priceWithFees') this.priceWithFees,
    @JsonKey(name: 'available') this.available,
    @JsonKey(name: 'purchaseLimit') this.purchaseLimit,
    @JsonKey(name: 'unlimited') this.unlimited,
    @JsonKey(name: 'requiresApproval') this.requiresApproval,
    @JsonKey(name: 'ticketType') this.ticketType,
    @JsonKey(name: 'perks') this.perks,
    @JsonKey(name: 'quantity') this.quantity,
  });

  factory _$TicketImpl.fromJson(Map<String, dynamic> json) =>
      _$$TicketImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'name')
  final String? name;
  @override
  @JsonKey(name: 'price')
  final int? price;
  @override
  @JsonKey(name: 'priceWithFees')
  final int? priceWithFees;
  @override
  @JsonKey(name: 'available')
  final int? available;
  @override
  @JsonKey(name: 'purchaseLimit')
  final int? purchaseLimit;
  @override
  @JsonKey(name: 'unlimited')
  final bool? unlimited;
  @override
  @JsonKey(name: 'requiresApproval')
  final bool? requiresApproval;
  @override
  @JsonKey(name: 'ticketType')
  final String? ticketType;
  @override
  @JsonKey(name: 'perks')
  final String? perks;
  @override
  @JsonKey(name: 'quantity')
  final int? quantity;

  @override
  String toString() {
    return 'Ticket(id: $id, name: $name, price: $price, priceWithFees: $priceWithFees, available: $available, purchaseLimit: $purchaseLimit, unlimited: $unlimited, requiresApproval: $requiresApproval, ticketType: $ticketType, perks: $perks, quantity: $quantity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TicketImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.priceWithFees, priceWithFees) ||
                other.priceWithFees == priceWithFees) &&
            (identical(other.available, available) ||
                other.available == available) &&
            (identical(other.purchaseLimit, purchaseLimit) ||
                other.purchaseLimit == purchaseLimit) &&
            (identical(other.unlimited, unlimited) ||
                other.unlimited == unlimited) &&
            (identical(other.requiresApproval, requiresApproval) ||
                other.requiresApproval == requiresApproval) &&
            (identical(other.ticketType, ticketType) ||
                other.ticketType == ticketType) &&
            (identical(other.perks, perks) || other.perks == perks) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    price,
    priceWithFees,
    available,
    purchaseLimit,
    unlimited,
    requiresApproval,
    ticketType,
    perks,
    quantity,
  );

  /// Create a copy of Ticket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TicketImplCopyWith<_$TicketImpl> get copyWith =>
      __$$TicketImplCopyWithImpl<_$TicketImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TicketImplToJson(this);
  }
}

abstract class _Ticket implements Ticket {
  const factory _Ticket({
    @JsonKey(name: 'id') final String? id,
    @JsonKey(name: 'name') final String? name,
    @JsonKey(name: 'price') final int? price,
    @JsonKey(name: 'priceWithFees') final int? priceWithFees,
    @JsonKey(name: 'available') final int? available,
    @JsonKey(name: 'purchaseLimit') final int? purchaseLimit,
    @JsonKey(name: 'unlimited') final bool? unlimited,
    @JsonKey(name: 'requiresApproval') final bool? requiresApproval,
    @JsonKey(name: 'ticketType') final String? ticketType,
    @JsonKey(name: 'perks') final String? perks,
    @JsonKey(name: 'quantity') final int? quantity,
  }) = _$TicketImpl;

  factory _Ticket.fromJson(Map<String, dynamic> json) = _$TicketImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  @JsonKey(name: 'name')
  String? get name;
  @override
  @JsonKey(name: 'price')
  int? get price;
  @override
  @JsonKey(name: 'priceWithFees')
  int? get priceWithFees;
  @override
  @JsonKey(name: 'available')
  int? get available;
  @override
  @JsonKey(name: 'purchaseLimit')
  int? get purchaseLimit;
  @override
  @JsonKey(name: 'unlimited')
  bool? get unlimited;
  @override
  @JsonKey(name: 'requiresApproval')
  bool? get requiresApproval;
  @override
  @JsonKey(name: 'ticketType')
  String? get ticketType;
  @override
  @JsonKey(name: 'perks')
  String? get perks;
  @override
  @JsonKey(name: 'quantity')
  int? get quantity;

  /// Create a copy of Ticket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TicketImplCopyWith<_$TicketImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
