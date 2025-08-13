// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'orderdetails_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

OrderDetails _$OrderDetailsFromJson(Map<String, dynamic> json) {
  return _OrderDetails.fromJson(json);
}

/// @nodoc
mixin _$OrderDetails {
  @JsonKey(name: 'event')
  Event? get event => throw _privateConstructorUsedError;
  @JsonKey(name: 'order')
  Order? get order => throw _privateConstructorUsedError;

  /// Serializes this OrderDetails to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OrderDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderDetailsCopyWith<OrderDetails> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderDetailsCopyWith<$Res> {
  factory $OrderDetailsCopyWith(
    OrderDetails value,
    $Res Function(OrderDetails) then,
  ) = _$OrderDetailsCopyWithImpl<$Res, OrderDetails>;
  @useResult
  $Res call({
    @JsonKey(name: 'event') Event? event,
    @JsonKey(name: 'order') Order? order,
  });

  $EventCopyWith<$Res>? get event;
  $OrderCopyWith<$Res>? get order;
}

/// @nodoc
class _$OrderDetailsCopyWithImpl<$Res, $Val extends OrderDetails>
    implements $OrderDetailsCopyWith<$Res> {
  _$OrderDetailsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OrderDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? event = freezed, Object? order = freezed}) {
    return _then(
      _value.copyWith(
            event: freezed == event
                ? _value.event
                : event // ignore: cast_nullable_to_non_nullable
                      as Event?,
            order: freezed == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                      as Order?,
          )
          as $Val,
    );
  }

  /// Create a copy of OrderDetails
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

  /// Create a copy of OrderDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OrderCopyWith<$Res>? get order {
    if (_value.order == null) {
      return null;
    }

    return $OrderCopyWith<$Res>(_value.order!, (value) {
      return _then(_value.copyWith(order: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OrderDetailsImplCopyWith<$Res>
    implements $OrderDetailsCopyWith<$Res> {
  factory _$$OrderDetailsImplCopyWith(
    _$OrderDetailsImpl value,
    $Res Function(_$OrderDetailsImpl) then,
  ) = __$$OrderDetailsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'event') Event? event,
    @JsonKey(name: 'order') Order? order,
  });

  @override
  $EventCopyWith<$Res>? get event;
  @override
  $OrderCopyWith<$Res>? get order;
}

/// @nodoc
class __$$OrderDetailsImplCopyWithImpl<$Res>
    extends _$OrderDetailsCopyWithImpl<$Res, _$OrderDetailsImpl>
    implements _$$OrderDetailsImplCopyWith<$Res> {
  __$$OrderDetailsImplCopyWithImpl(
    _$OrderDetailsImpl _value,
    $Res Function(_$OrderDetailsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of OrderDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? event = freezed, Object? order = freezed}) {
    return _then(
      _$OrderDetailsImpl(
        event: freezed == event
            ? _value.event
            : event // ignore: cast_nullable_to_non_nullable
                  as Event?,
        order: freezed == order
            ? _value.order
            : order // ignore: cast_nullable_to_non_nullable
                  as Order?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderDetailsImpl implements _OrderDetails {
  const _$OrderDetailsImpl({
    @JsonKey(name: 'event') this.event,
    @JsonKey(name: 'order') this.order,
  });

  factory _$OrderDetailsImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderDetailsImplFromJson(json);

  @override
  @JsonKey(name: 'event')
  final Event? event;
  @override
  @JsonKey(name: 'order')
  final Order? order;

  @override
  String toString() {
    return 'OrderDetails(event: $event, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderDetailsImpl &&
            (identical(other.event, event) || other.event == event) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, event, order);

  /// Create a copy of OrderDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderDetailsImplCopyWith<_$OrderDetailsImpl> get copyWith =>
      __$$OrderDetailsImplCopyWithImpl<_$OrderDetailsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderDetailsImplToJson(this);
  }
}

abstract class _OrderDetails implements OrderDetails {
  const factory _OrderDetails({
    @JsonKey(name: 'event') final Event? event,
    @JsonKey(name: 'order') final Order? order,
  }) = _$OrderDetailsImpl;

  factory _OrderDetails.fromJson(Map<String, dynamic> json) =
      _$OrderDetailsImpl.fromJson;

  @override
  @JsonKey(name: 'event')
  Event? get event;
  @override
  @JsonKey(name: 'order')
  Order? get order;

  /// Create a copy of OrderDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderDetailsImplCopyWith<_$OrderDetailsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Event _$EventFromJson(Map<String, dynamic> json) {
  return _Event.fromJson(json);
}

/// @nodoc
mixin _$Event {
  @JsonKey(name: 'name')
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'info')
  String? get info => throw _privateConstructorUsedError;
  @JsonKey(name: 'timeDate')
  TimeDate? get timeDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'address')
  Address? get address => throw _privateConstructorUsedError;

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
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'info') String? info,
    @JsonKey(name: 'timeDate') TimeDate? timeDate,
    @JsonKey(name: 'address') Address? address,
  });

  $TimeDateCopyWith<$Res>? get timeDate;
  $AddressCopyWith<$Res>? get address;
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
    Object? name = freezed,
    Object? info = freezed,
    Object? timeDate = freezed,
    Object? address = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            info: freezed == info
                ? _value.info
                : info // ignore: cast_nullable_to_non_nullable
                      as String?,
            timeDate: freezed == timeDate
                ? _value.timeDate
                : timeDate // ignore: cast_nullable_to_non_nullable
                      as TimeDate?,
            address: freezed == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as Address?,
          )
          as $Val,
    );
  }

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TimeDateCopyWith<$Res>? get timeDate {
    if (_value.timeDate == null) {
      return null;
    }

    return $TimeDateCopyWith<$Res>(_value.timeDate!, (value) {
      return _then(_value.copyWith(timeDate: value) as $Val);
    });
  }

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AddressCopyWith<$Res>? get address {
    if (_value.address == null) {
      return null;
    }

    return $AddressCopyWith<$Res>(_value.address!, (value) {
      return _then(_value.copyWith(address: value) as $Val);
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
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'info') String? info,
    @JsonKey(name: 'timeDate') TimeDate? timeDate,
    @JsonKey(name: 'address') Address? address,
  });

  @override
  $TimeDateCopyWith<$Res>? get timeDate;
  @override
  $AddressCopyWith<$Res>? get address;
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
    Object? name = freezed,
    Object? info = freezed,
    Object? timeDate = freezed,
    Object? address = freezed,
  }) {
    return _then(
      _$EventImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        info: freezed == info
            ? _value.info
            : info // ignore: cast_nullable_to_non_nullable
                  as String?,
        timeDate: freezed == timeDate
            ? _value.timeDate
            : timeDate // ignore: cast_nullable_to_non_nullable
                  as TimeDate?,
        address: freezed == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as Address?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EventImpl implements _Event {
  const _$EventImpl({
    @JsonKey(name: 'name') this.name,
    @JsonKey(name: 'info') this.info,
    @JsonKey(name: 'timeDate') this.timeDate,
    @JsonKey(name: 'address') this.address,
  });

  factory _$EventImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventImplFromJson(json);

  @override
  @JsonKey(name: 'name')
  final String? name;
  @override
  @JsonKey(name: 'info')
  final String? info;
  @override
  @JsonKey(name: 'timeDate')
  final TimeDate? timeDate;
  @override
  @JsonKey(name: 'address')
  final Address? address;

  @override
  String toString() {
    return 'Event(name: $name, info: $info, timeDate: $timeDate, address: $address)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.info, info) || other.info == info) &&
            (identical(other.timeDate, timeDate) ||
                other.timeDate == timeDate) &&
            (identical(other.address, address) || other.address == address));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, info, timeDate, address);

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
    @JsonKey(name: 'name') final String? name,
    @JsonKey(name: 'info') final String? info,
    @JsonKey(name: 'timeDate') final TimeDate? timeDate,
    @JsonKey(name: 'address') final Address? address,
  }) = _$EventImpl;

  factory _Event.fromJson(Map<String, dynamic> json) = _$EventImpl.fromJson;

  @override
  @JsonKey(name: 'name')
  String? get name;
  @override
  @JsonKey(name: 'info')
  String? get info;
  @override
  @JsonKey(name: 'timeDate')
  TimeDate? get timeDate;
  @override
  @JsonKey(name: 'address')
  Address? get address;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventImplCopyWith<_$EventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Address _$AddressFromJson(Map<String, dynamic> json) {
  return _Address.fromJson(json);
}

/// @nodoc
mixin _$Address {
  @JsonKey(name: 'type')
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'coordinates')
  List<double>? get coordinates => throw _privateConstructorUsedError;
  @JsonKey(name: 'address')
  String? get address => throw _privateConstructorUsedError;
  @JsonKey(name: 'placeName')
  String? get placeName => throw _privateConstructorUsedError;

  /// Serializes this Address to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AddressCopyWith<Address> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddressCopyWith<$Res> {
  factory $AddressCopyWith(Address value, $Res Function(Address) then) =
      _$AddressCopyWithImpl<$Res, Address>;
  @useResult
  $Res call({
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'coordinates') List<double>? coordinates,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'placeName') String? placeName,
  });
}

/// @nodoc
class _$AddressCopyWithImpl<$Res, $Val extends Address>
    implements $AddressCopyWith<$Res> {
  _$AddressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
    Object? coordinates = freezed,
    Object? address = freezed,
    Object? placeName = freezed,
  }) {
    return _then(
      _value.copyWith(
            type: freezed == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String?,
            coordinates: freezed == coordinates
                ? _value.coordinates
                : coordinates // ignore: cast_nullable_to_non_nullable
                      as List<double>?,
            address: freezed == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String?,
            placeName: freezed == placeName
                ? _value.placeName
                : placeName // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AddressImplCopyWith<$Res> implements $AddressCopyWith<$Res> {
  factory _$$AddressImplCopyWith(
    _$AddressImpl value,
    $Res Function(_$AddressImpl) then,
  ) = __$$AddressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'coordinates') List<double>? coordinates,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'placeName') String? placeName,
  });
}

/// @nodoc
class __$$AddressImplCopyWithImpl<$Res>
    extends _$AddressCopyWithImpl<$Res, _$AddressImpl>
    implements _$$AddressImplCopyWith<$Res> {
  __$$AddressImplCopyWithImpl(
    _$AddressImpl _value,
    $Res Function(_$AddressImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
    Object? coordinates = freezed,
    Object? address = freezed,
    Object? placeName = freezed,
  }) {
    return _then(
      _$AddressImpl(
        type: freezed == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String?,
        coordinates: freezed == coordinates
            ? _value._coordinates
            : coordinates // ignore: cast_nullable_to_non_nullable
                  as List<double>?,
        address: freezed == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String?,
        placeName: freezed == placeName
            ? _value.placeName
            : placeName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AddressImpl implements _Address {
  const _$AddressImpl({
    @JsonKey(name: 'type') this.type,
    @JsonKey(name: 'coordinates') final List<double>? coordinates,
    @JsonKey(name: 'address') this.address,
    @JsonKey(name: 'placeName') this.placeName,
  }) : _coordinates = coordinates;

  factory _$AddressImpl.fromJson(Map<String, dynamic> json) =>
      _$$AddressImplFromJson(json);

  @override
  @JsonKey(name: 'type')
  final String? type;
  final List<double>? _coordinates;
  @override
  @JsonKey(name: 'coordinates')
  List<double>? get coordinates {
    final value = _coordinates;
    if (value == null) return null;
    if (_coordinates is EqualUnmodifiableListView) return _coordinates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'address')
  final String? address;
  @override
  @JsonKey(name: 'placeName')
  final String? placeName;

  @override
  String toString() {
    return 'Address(type: $type, coordinates: $coordinates, address: $address, placeName: $placeName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddressImpl &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(
              other._coordinates,
              _coordinates,
            ) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.placeName, placeName) ||
                other.placeName == placeName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    type,
    const DeepCollectionEquality().hash(_coordinates),
    address,
    placeName,
  );

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddressImplCopyWith<_$AddressImpl> get copyWith =>
      __$$AddressImplCopyWithImpl<_$AddressImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AddressImplToJson(this);
  }
}

abstract class _Address implements Address {
  const factory _Address({
    @JsonKey(name: 'type') final String? type,
    @JsonKey(name: 'coordinates') final List<double>? coordinates,
    @JsonKey(name: 'address') final String? address,
    @JsonKey(name: 'placeName') final String? placeName,
  }) = _$AddressImpl;

  factory _Address.fromJson(Map<String, dynamic> json) = _$AddressImpl.fromJson;

  @override
  @JsonKey(name: 'type')
  String? get type;
  @override
  @JsonKey(name: 'coordinates')
  List<double>? get coordinates;
  @override
  @JsonKey(name: 'address')
  String? get address;
  @override
  @JsonKey(name: 'placeName')
  String? get placeName;

  /// Create a copy of Address
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddressImplCopyWith<_$AddressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TimeDate _$TimeDateFromJson(Map<String, dynamic> json) {
  return _TimeDate.fromJson(json);
}

/// @nodoc
mixin _$TimeDate {
  @JsonKey(name: 'start')
  DateTime? get start => throw _privateConstructorUsedError;
  @JsonKey(name: 'end')
  DateTime? get end => throw _privateConstructorUsedError;

  /// Serializes this TimeDate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TimeDate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimeDateCopyWith<TimeDate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimeDateCopyWith<$Res> {
  factory $TimeDateCopyWith(TimeDate value, $Res Function(TimeDate) then) =
      _$TimeDateCopyWithImpl<$Res, TimeDate>;
  @useResult
  $Res call({
    @JsonKey(name: 'start') DateTime? start,
    @JsonKey(name: 'end') DateTime? end,
  });
}

/// @nodoc
class _$TimeDateCopyWithImpl<$Res, $Val extends TimeDate>
    implements $TimeDateCopyWith<$Res> {
  _$TimeDateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimeDate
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
abstract class _$$TimeDateImplCopyWith<$Res>
    implements $TimeDateCopyWith<$Res> {
  factory _$$TimeDateImplCopyWith(
    _$TimeDateImpl value,
    $Res Function(_$TimeDateImpl) then,
  ) = __$$TimeDateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'start') DateTime? start,
    @JsonKey(name: 'end') DateTime? end,
  });
}

/// @nodoc
class __$$TimeDateImplCopyWithImpl<$Res>
    extends _$TimeDateCopyWithImpl<$Res, _$TimeDateImpl>
    implements _$$TimeDateImplCopyWith<$Res> {
  __$$TimeDateImplCopyWithImpl(
    _$TimeDateImpl _value,
    $Res Function(_$TimeDateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TimeDate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? start = freezed, Object? end = freezed}) {
    return _then(
      _$TimeDateImpl(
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
class _$TimeDateImpl implements _TimeDate {
  const _$TimeDateImpl({
    @JsonKey(name: 'start') this.start,
    @JsonKey(name: 'end') this.end,
  });

  factory _$TimeDateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimeDateImplFromJson(json);

  @override
  @JsonKey(name: 'start')
  final DateTime? start;
  @override
  @JsonKey(name: 'end')
  final DateTime? end;

  @override
  String toString() {
    return 'TimeDate(start: $start, end: $end)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeDateImpl &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.end, end) || other.end == end));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, start, end);

  /// Create a copy of TimeDate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeDateImplCopyWith<_$TimeDateImpl> get copyWith =>
      __$$TimeDateImplCopyWithImpl<_$TimeDateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TimeDateImplToJson(this);
  }
}

abstract class _TimeDate implements TimeDate {
  const factory _TimeDate({
    @JsonKey(name: 'start') final DateTime? start,
    @JsonKey(name: 'end') final DateTime? end,
  }) = _$TimeDateImpl;

  factory _TimeDate.fromJson(Map<String, dynamic> json) =
      _$TimeDateImpl.fromJson;

  @override
  @JsonKey(name: 'start')
  DateTime? get start;
  @override
  @JsonKey(name: 'end')
  DateTime? get end;

  /// Create a copy of TimeDate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimeDateImplCopyWith<_$TimeDateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Order _$OrderFromJson(Map<String, dynamic> json) {
  return _Order.fromJson(json);
}

/// @nodoc
mixin _$Order {
  @JsonKey(name: 'id')
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'purchaseDate')
  String? get purchaseDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'tickets')
  List<Ticket>? get tickets => throw _privateConstructorUsedError;
  @JsonKey(name: 'totalAmount')
  int? get totalAmount => throw _privateConstructorUsedError;
  @JsonKey(name: 'platformFee')
  int? get platformFee => throw _privateConstructorUsedError;

  /// Serializes this Order to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OrderCopyWith<Order> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OrderCopyWith<$Res> {
  factory $OrderCopyWith(Order value, $Res Function(Order) then) =
      _$OrderCopyWithImpl<$Res, Order>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'purchaseDate') String? purchaseDate,
    @JsonKey(name: 'tickets') List<Ticket>? tickets,
    @JsonKey(name: 'totalAmount') int? totalAmount,
    @JsonKey(name: 'platformFee') int? platformFee,
  });
}

/// @nodoc
class _$OrderCopyWithImpl<$Res, $Val extends Order>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? purchaseDate = freezed,
    Object? tickets = freezed,
    Object? totalAmount = freezed,
    Object? platformFee = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            purchaseDate: freezed == purchaseDate
                ? _value.purchaseDate
                : purchaseDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            tickets: freezed == tickets
                ? _value.tickets
                : tickets // ignore: cast_nullable_to_non_nullable
                      as List<Ticket>?,
            totalAmount: freezed == totalAmount
                ? _value.totalAmount
                : totalAmount // ignore: cast_nullable_to_non_nullable
                      as int?,
            platformFee: freezed == platformFee
                ? _value.platformFee
                : platformFee // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$OrderImplCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$$OrderImplCopyWith(
    _$OrderImpl value,
    $Res Function(_$OrderImpl) then,
  ) = __$$OrderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'purchaseDate') String? purchaseDate,
    @JsonKey(name: 'tickets') List<Ticket>? tickets,
    @JsonKey(name: 'totalAmount') int? totalAmount,
    @JsonKey(name: 'platformFee') int? platformFee,
  });
}

/// @nodoc
class __$$OrderImplCopyWithImpl<$Res>
    extends _$OrderCopyWithImpl<$Res, _$OrderImpl>
    implements _$$OrderImplCopyWith<$Res> {
  __$$OrderImplCopyWithImpl(
    _$OrderImpl _value,
    $Res Function(_$OrderImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? purchaseDate = freezed,
    Object? tickets = freezed,
    Object? totalAmount = freezed,
    Object? platformFee = freezed,
  }) {
    return _then(
      _$OrderImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        purchaseDate: freezed == purchaseDate
            ? _value.purchaseDate
            : purchaseDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        tickets: freezed == tickets
            ? _value._tickets
            : tickets // ignore: cast_nullable_to_non_nullable
                  as List<Ticket>?,
        totalAmount: freezed == totalAmount
            ? _value.totalAmount
            : totalAmount // ignore: cast_nullable_to_non_nullable
                  as int?,
        platformFee: freezed == platformFee
            ? _value.platformFee
            : platformFee // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$OrderImpl implements _Order {
  const _$OrderImpl({
    @JsonKey(name: 'id') this.id,
    @JsonKey(name: 'purchaseDate') this.purchaseDate,
    @JsonKey(name: 'tickets') final List<Ticket>? tickets,
    @JsonKey(name: 'totalAmount') this.totalAmount,
    @JsonKey(name: 'platformFee') this.platformFee,
  }) : _tickets = tickets;

  factory _$OrderImpl.fromJson(Map<String, dynamic> json) =>
      _$$OrderImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String? id;
  @override
  @JsonKey(name: 'purchaseDate')
  final String? purchaseDate;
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
  @JsonKey(name: 'totalAmount')
  final int? totalAmount;
  @override
  @JsonKey(name: 'platformFee')
  final int? platformFee;

  @override
  String toString() {
    return 'Order(id: $id, purchaseDate: $purchaseDate, tickets: $tickets, totalAmount: $totalAmount, platformFee: $platformFee)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OrderImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            const DeepCollectionEquality().equals(other._tickets, _tickets) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.platformFee, platformFee) ||
                other.platformFee == platformFee));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    purchaseDate,
    const DeepCollectionEquality().hash(_tickets),
    totalAmount,
    platformFee,
  );

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OrderImplCopyWith<_$OrderImpl> get copyWith =>
      __$$OrderImplCopyWithImpl<_$OrderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OrderImplToJson(this);
  }
}

abstract class _Order implements Order {
  const factory _Order({
    @JsonKey(name: 'id') final String? id,
    @JsonKey(name: 'purchaseDate') final String? purchaseDate,
    @JsonKey(name: 'tickets') final List<Ticket>? tickets,
    @JsonKey(name: 'totalAmount') final int? totalAmount,
    @JsonKey(name: 'platformFee') final int? platformFee,
  }) = _$OrderImpl;

  factory _Order.fromJson(Map<String, dynamic> json) = _$OrderImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String? get id;
  @override
  @JsonKey(name: 'purchaseDate')
  String? get purchaseDate;
  @override
  @JsonKey(name: 'tickets')
  List<Ticket>? get tickets;
  @override
  @JsonKey(name: 'totalAmount')
  int? get totalAmount;
  @override
  @JsonKey(name: 'platformFee')
  int? get platformFee;

  /// Create a copy of Order
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OrderImplCopyWith<_$OrderImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Ticket _$TicketFromJson(Map<String, dynamic> json) {
  return _Ticket.fromJson(json);
}

/// @nodoc
mixin _$Ticket {
  @JsonKey(name: 'ticketId')
  TicketId? get ticketId => throw _privateConstructorUsedError;
  @JsonKey(name: 'quantity')
  int? get quantity => throw _privateConstructorUsedError;
  @JsonKey(name: 'price')
  int? get price => throw _privateConstructorUsedError;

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
    @JsonKey(name: 'ticketId') TicketId? ticketId,
    @JsonKey(name: 'quantity') int? quantity,
    @JsonKey(name: 'price') int? price,
  });

  $TicketIdCopyWith<$Res>? get ticketId;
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
    Object? ticketId = freezed,
    Object? quantity = freezed,
    Object? price = freezed,
  }) {
    return _then(
      _value.copyWith(
            ticketId: freezed == ticketId
                ? _value.ticketId
                : ticketId // ignore: cast_nullable_to_non_nullable
                      as TicketId?,
            quantity: freezed == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }

  /// Create a copy of Ticket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TicketIdCopyWith<$Res>? get ticketId {
    if (_value.ticketId == null) {
      return null;
    }

    return $TicketIdCopyWith<$Res>(_value.ticketId!, (value) {
      return _then(_value.copyWith(ticketId: value) as $Val);
    });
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
    @JsonKey(name: 'ticketId') TicketId? ticketId,
    @JsonKey(name: 'quantity') int? quantity,
    @JsonKey(name: 'price') int? price,
  });

  @override
  $TicketIdCopyWith<$Res>? get ticketId;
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
    Object? ticketId = freezed,
    Object? quantity = freezed,
    Object? price = freezed,
  }) {
    return _then(
      _$TicketImpl(
        ticketId: freezed == ticketId
            ? _value.ticketId
            : ticketId // ignore: cast_nullable_to_non_nullable
                  as TicketId?,
        quantity: freezed == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TicketImpl implements _Ticket {
  const _$TicketImpl({
    @JsonKey(name: 'ticketId') this.ticketId,
    @JsonKey(name: 'quantity') this.quantity,
    @JsonKey(name: 'price') this.price,
  });

  factory _$TicketImpl.fromJson(Map<String, dynamic> json) =>
      _$$TicketImplFromJson(json);

  @override
  @JsonKey(name: 'ticketId')
  final TicketId? ticketId;
  @override
  @JsonKey(name: 'quantity')
  final int? quantity;
  @override
  @JsonKey(name: 'price')
  final int? price;

  @override
  String toString() {
    return 'Ticket(ticketId: $ticketId, quantity: $quantity, price: $price)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TicketImpl &&
            (identical(other.ticketId, ticketId) ||
                other.ticketId == ticketId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.price, price) || other.price == price));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, ticketId, quantity, price);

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
    @JsonKey(name: 'ticketId') final TicketId? ticketId,
    @JsonKey(name: 'quantity') final int? quantity,
    @JsonKey(name: 'price') final int? price,
  }) = _$TicketImpl;

  factory _Ticket.fromJson(Map<String, dynamic> json) = _$TicketImpl.fromJson;

  @override
  @JsonKey(name: 'ticketId')
  TicketId? get ticketId;
  @override
  @JsonKey(name: 'quantity')
  int? get quantity;
  @override
  @JsonKey(name: 'price')
  int? get price;

  /// Create a copy of Ticket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TicketImplCopyWith<_$TicketImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TicketId _$TicketIdFromJson(Map<String, dynamic> json) {
  return _TicketId.fromJson(json);
}

/// @nodoc
mixin _$TicketId {
  @JsonKey(name: '_id')
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'event')
  String? get event => throw _privateConstructorUsedError;
  @JsonKey(name: 'about')
  String? get about => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'price')
  int? get price => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'limit')
  int? get limit => throw _privateConstructorUsedError;
  @JsonKey(name: 'purchaseLimit')
  int? get purchaseLimit => throw _privateConstructorUsedError;
  @JsonKey(name: 'sold')
  int? get sold => throw _privateConstructorUsedError;
  @JsonKey(name: 'unlimited')
  bool? get unlimited => throw _privateConstructorUsedError;
  @JsonKey(name: 'inviteOnly')
  bool? get inviteOnly => throw _privateConstructorUsedError;
  @JsonKey(name: 'inviteesMessage')
  String? get inviteesMessage => throw _privateConstructorUsedError;
  @JsonKey(name: 'transferFees')
  bool? get transferFees => throw _privateConstructorUsedError;
  @JsonKey(name: 'ticketType')
  String? get ticketType => throw _privateConstructorUsedError;
  @JsonKey(name: 'perks')
  String? get perks => throw _privateConstructorUsedError;
  @JsonKey(name: 'requiresApproval')
  bool? get requiresApproval => throw _privateConstructorUsedError;
  @JsonKey(name: 'ticketSchedules')
  List<dynamic>? get ticketSchedules => throw _privateConstructorUsedError;
  @JsonKey(name: 'customFields')
  List<dynamic>? get customFields => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdAt')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updatedAt')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: '__v')
  int? get v => throw _privateConstructorUsedError;

  /// Serializes this TicketId to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TicketId
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TicketIdCopyWith<TicketId> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TicketIdCopyWith<$Res> {
  factory $TicketIdCopyWith(TicketId value, $Res Function(TicketId) then) =
      _$TicketIdCopyWithImpl<$Res, TicketId>;
  @useResult
  $Res call({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'event') String? event,
    @JsonKey(name: 'about') String? about,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'price') int? price,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'limit') int? limit,
    @JsonKey(name: 'purchaseLimit') int? purchaseLimit,
    @JsonKey(name: 'sold') int? sold,
    @JsonKey(name: 'unlimited') bool? unlimited,
    @JsonKey(name: 'inviteOnly') bool? inviteOnly,
    @JsonKey(name: 'inviteesMessage') String? inviteesMessage,
    @JsonKey(name: 'transferFees') bool? transferFees,
    @JsonKey(name: 'ticketType') String? ticketType,
    @JsonKey(name: 'perks') String? perks,
    @JsonKey(name: 'requiresApproval') bool? requiresApproval,
    @JsonKey(name: 'ticketSchedules') List<dynamic>? ticketSchedules,
    @JsonKey(name: 'customFields') List<dynamic>? customFields,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
  });
}

/// @nodoc
class _$TicketIdCopyWithImpl<$Res, $Val extends TicketId>
    implements $TicketIdCopyWith<$Res> {
  _$TicketIdCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TicketId
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? event = freezed,
    Object? about = freezed,
    Object? name = freezed,
    Object? price = freezed,
    Object? status = freezed,
    Object? limit = freezed,
    Object? purchaseLimit = freezed,
    Object? sold = freezed,
    Object? unlimited = freezed,
    Object? inviteOnly = freezed,
    Object? inviteesMessage = freezed,
    Object? transferFees = freezed,
    Object? ticketType = freezed,
    Object? perks = freezed,
    Object? requiresApproval = freezed,
    Object? ticketSchedules = freezed,
    Object? customFields = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? v = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            event: freezed == event
                ? _value.event
                : event // ignore: cast_nullable_to_non_nullable
                      as String?,
            about: freezed == about
                ? _value.about
                : about // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            limit: freezed == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as int?,
            purchaseLimit: freezed == purchaseLimit
                ? _value.purchaseLimit
                : purchaseLimit // ignore: cast_nullable_to_non_nullable
                      as int?,
            sold: freezed == sold
                ? _value.sold
                : sold // ignore: cast_nullable_to_non_nullable
                      as int?,
            unlimited: freezed == unlimited
                ? _value.unlimited
                : unlimited // ignore: cast_nullable_to_non_nullable
                      as bool?,
            inviteOnly: freezed == inviteOnly
                ? _value.inviteOnly
                : inviteOnly // ignore: cast_nullable_to_non_nullable
                      as bool?,
            inviteesMessage: freezed == inviteesMessage
                ? _value.inviteesMessage
                : inviteesMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
            transferFees: freezed == transferFees
                ? _value.transferFees
                : transferFees // ignore: cast_nullable_to_non_nullable
                      as bool?,
            ticketType: freezed == ticketType
                ? _value.ticketType
                : ticketType // ignore: cast_nullable_to_non_nullable
                      as String?,
            perks: freezed == perks
                ? _value.perks
                : perks // ignore: cast_nullable_to_non_nullable
                      as String?,
            requiresApproval: freezed == requiresApproval
                ? _value.requiresApproval
                : requiresApproval // ignore: cast_nullable_to_non_nullable
                      as bool?,
            ticketSchedules: freezed == ticketSchedules
                ? _value.ticketSchedules
                : ticketSchedules // ignore: cast_nullable_to_non_nullable
                      as List<dynamic>?,
            customFields: freezed == customFields
                ? _value.customFields
                : customFields // ignore: cast_nullable_to_non_nullable
                      as List<dynamic>?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            v: freezed == v
                ? _value.v
                : v // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TicketIdImplCopyWith<$Res>
    implements $TicketIdCopyWith<$Res> {
  factory _$$TicketIdImplCopyWith(
    _$TicketIdImpl value,
    $Res Function(_$TicketIdImpl) then,
  ) = __$$TicketIdImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'event') String? event,
    @JsonKey(name: 'about') String? about,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'price') int? price,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'limit') int? limit,
    @JsonKey(name: 'purchaseLimit') int? purchaseLimit,
    @JsonKey(name: 'sold') int? sold,
    @JsonKey(name: 'unlimited') bool? unlimited,
    @JsonKey(name: 'inviteOnly') bool? inviteOnly,
    @JsonKey(name: 'inviteesMessage') String? inviteesMessage,
    @JsonKey(name: 'transferFees') bool? transferFees,
    @JsonKey(name: 'ticketType') String? ticketType,
    @JsonKey(name: 'perks') String? perks,
    @JsonKey(name: 'requiresApproval') bool? requiresApproval,
    @JsonKey(name: 'ticketSchedules') List<dynamic>? ticketSchedules,
    @JsonKey(name: 'customFields') List<dynamic>? customFields,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
  });
}

/// @nodoc
class __$$TicketIdImplCopyWithImpl<$Res>
    extends _$TicketIdCopyWithImpl<$Res, _$TicketIdImpl>
    implements _$$TicketIdImplCopyWith<$Res> {
  __$$TicketIdImplCopyWithImpl(
    _$TicketIdImpl _value,
    $Res Function(_$TicketIdImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TicketId
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? event = freezed,
    Object? about = freezed,
    Object? name = freezed,
    Object? price = freezed,
    Object? status = freezed,
    Object? limit = freezed,
    Object? purchaseLimit = freezed,
    Object? sold = freezed,
    Object? unlimited = freezed,
    Object? inviteOnly = freezed,
    Object? inviteesMessage = freezed,
    Object? transferFees = freezed,
    Object? ticketType = freezed,
    Object? perks = freezed,
    Object? requiresApproval = freezed,
    Object? ticketSchedules = freezed,
    Object? customFields = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? v = freezed,
  }) {
    return _then(
      _$TicketIdImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        event: freezed == event
            ? _value.event
            : event // ignore: cast_nullable_to_non_nullable
                  as String?,
        about: freezed == about
            ? _value.about
            : about // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        limit: freezed == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int?,
        purchaseLimit: freezed == purchaseLimit
            ? _value.purchaseLimit
            : purchaseLimit // ignore: cast_nullable_to_non_nullable
                  as int?,
        sold: freezed == sold
            ? _value.sold
            : sold // ignore: cast_nullable_to_non_nullable
                  as int?,
        unlimited: freezed == unlimited
            ? _value.unlimited
            : unlimited // ignore: cast_nullable_to_non_nullable
                  as bool?,
        inviteOnly: freezed == inviteOnly
            ? _value.inviteOnly
            : inviteOnly // ignore: cast_nullable_to_non_nullable
                  as bool?,
        inviteesMessage: freezed == inviteesMessage
            ? _value.inviteesMessage
            : inviteesMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        transferFees: freezed == transferFees
            ? _value.transferFees
            : transferFees // ignore: cast_nullable_to_non_nullable
                  as bool?,
        ticketType: freezed == ticketType
            ? _value.ticketType
            : ticketType // ignore: cast_nullable_to_non_nullable
                  as String?,
        perks: freezed == perks
            ? _value.perks
            : perks // ignore: cast_nullable_to_non_nullable
                  as String?,
        requiresApproval: freezed == requiresApproval
            ? _value.requiresApproval
            : requiresApproval // ignore: cast_nullable_to_non_nullable
                  as bool?,
        ticketSchedules: freezed == ticketSchedules
            ? _value._ticketSchedules
            : ticketSchedules // ignore: cast_nullable_to_non_nullable
                  as List<dynamic>?,
        customFields: freezed == customFields
            ? _value._customFields
            : customFields // ignore: cast_nullable_to_non_nullable
                  as List<dynamic>?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        v: freezed == v
            ? _value.v
            : v // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TicketIdImpl implements _TicketId {
  const _$TicketIdImpl({
    @JsonKey(name: '_id') this.id,
    @JsonKey(name: 'event') this.event,
    @JsonKey(name: 'about') this.about,
    @JsonKey(name: 'name') this.name,
    @JsonKey(name: 'price') this.price,
    @JsonKey(name: 'status') this.status,
    @JsonKey(name: 'limit') this.limit,
    @JsonKey(name: 'purchaseLimit') this.purchaseLimit,
    @JsonKey(name: 'sold') this.sold,
    @JsonKey(name: 'unlimited') this.unlimited,
    @JsonKey(name: 'inviteOnly') this.inviteOnly,
    @JsonKey(name: 'inviteesMessage') this.inviteesMessage,
    @JsonKey(name: 'transferFees') this.transferFees,
    @JsonKey(name: 'ticketType') this.ticketType,
    @JsonKey(name: 'perks') this.perks,
    @JsonKey(name: 'requiresApproval') this.requiresApproval,
    @JsonKey(name: 'ticketSchedules') final List<dynamic>? ticketSchedules,
    @JsonKey(name: 'customFields') final List<dynamic>? customFields,
    @JsonKey(name: 'createdAt') this.createdAt,
    @JsonKey(name: 'updatedAt') this.updatedAt,
    @JsonKey(name: '__v') this.v,
  }) : _ticketSchedules = ticketSchedules,
       _customFields = customFields;

  factory _$TicketIdImpl.fromJson(Map<String, dynamic> json) =>
      _$$TicketIdImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String? id;
  @override
  @JsonKey(name: 'event')
  final String? event;
  @override
  @JsonKey(name: 'about')
  final String? about;
  @override
  @JsonKey(name: 'name')
  final String? name;
  @override
  @JsonKey(name: 'price')
  final int? price;
  @override
  @JsonKey(name: 'status')
  final String? status;
  @override
  @JsonKey(name: 'limit')
  final int? limit;
  @override
  @JsonKey(name: 'purchaseLimit')
  final int? purchaseLimit;
  @override
  @JsonKey(name: 'sold')
  final int? sold;
  @override
  @JsonKey(name: 'unlimited')
  final bool? unlimited;
  @override
  @JsonKey(name: 'inviteOnly')
  final bool? inviteOnly;
  @override
  @JsonKey(name: 'inviteesMessage')
  final String? inviteesMessage;
  @override
  @JsonKey(name: 'transferFees')
  final bool? transferFees;
  @override
  @JsonKey(name: 'ticketType')
  final String? ticketType;
  @override
  @JsonKey(name: 'perks')
  final String? perks;
  @override
  @JsonKey(name: 'requiresApproval')
  final bool? requiresApproval;
  final List<dynamic>? _ticketSchedules;
  @override
  @JsonKey(name: 'ticketSchedules')
  List<dynamic>? get ticketSchedules {
    final value = _ticketSchedules;
    if (value == null) return null;
    if (_ticketSchedules is EqualUnmodifiableListView) return _ticketSchedules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<dynamic>? _customFields;
  @override
  @JsonKey(name: 'customFields')
  List<dynamic>? get customFields {
    final value = _customFields;
    if (value == null) return null;
    if (_customFields is EqualUnmodifiableListView) return _customFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'createdAt')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  final DateTime? updatedAt;
  @override
  @JsonKey(name: '__v')
  final int? v;

  @override
  String toString() {
    return 'TicketId(id: $id, event: $event, about: $about, name: $name, price: $price, status: $status, limit: $limit, purchaseLimit: $purchaseLimit, sold: $sold, unlimited: $unlimited, inviteOnly: $inviteOnly, inviteesMessage: $inviteesMessage, transferFees: $transferFees, ticketType: $ticketType, perks: $perks, requiresApproval: $requiresApproval, ticketSchedules: $ticketSchedules, customFields: $customFields, createdAt: $createdAt, updatedAt: $updatedAt, v: $v)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TicketIdImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.event, event) || other.event == event) &&
            (identical(other.about, about) || other.about == about) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.purchaseLimit, purchaseLimit) ||
                other.purchaseLimit == purchaseLimit) &&
            (identical(other.sold, sold) || other.sold == sold) &&
            (identical(other.unlimited, unlimited) ||
                other.unlimited == unlimited) &&
            (identical(other.inviteOnly, inviteOnly) ||
                other.inviteOnly == inviteOnly) &&
            (identical(other.inviteesMessage, inviteesMessage) ||
                other.inviteesMessage == inviteesMessage) &&
            (identical(other.transferFees, transferFees) ||
                other.transferFees == transferFees) &&
            (identical(other.ticketType, ticketType) ||
                other.ticketType == ticketType) &&
            (identical(other.perks, perks) || other.perks == perks) &&
            (identical(other.requiresApproval, requiresApproval) ||
                other.requiresApproval == requiresApproval) &&
            const DeepCollectionEquality().equals(
              other._ticketSchedules,
              _ticketSchedules,
            ) &&
            const DeepCollectionEquality().equals(
              other._customFields,
              _customFields,
            ) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.v, v) || other.v == v));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    event,
    about,
    name,
    price,
    status,
    limit,
    purchaseLimit,
    sold,
    unlimited,
    inviteOnly,
    inviteesMessage,
    transferFees,
    ticketType,
    perks,
    requiresApproval,
    const DeepCollectionEquality().hash(_ticketSchedules),
    const DeepCollectionEquality().hash(_customFields),
    createdAt,
    updatedAt,
    v,
  ]);

  /// Create a copy of TicketId
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TicketIdImplCopyWith<_$TicketIdImpl> get copyWith =>
      __$$TicketIdImplCopyWithImpl<_$TicketIdImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TicketIdImplToJson(this);
  }
}

abstract class _TicketId implements TicketId {
  const factory _TicketId({
    @JsonKey(name: '_id') final String? id,
    @JsonKey(name: 'event') final String? event,
    @JsonKey(name: 'about') final String? about,
    @JsonKey(name: 'name') final String? name,
    @JsonKey(name: 'price') final int? price,
    @JsonKey(name: 'status') final String? status,
    @JsonKey(name: 'limit') final int? limit,
    @JsonKey(name: 'purchaseLimit') final int? purchaseLimit,
    @JsonKey(name: 'sold') final int? sold,
    @JsonKey(name: 'unlimited') final bool? unlimited,
    @JsonKey(name: 'inviteOnly') final bool? inviteOnly,
    @JsonKey(name: 'inviteesMessage') final String? inviteesMessage,
    @JsonKey(name: 'transferFees') final bool? transferFees,
    @JsonKey(name: 'ticketType') final String? ticketType,
    @JsonKey(name: 'perks') final String? perks,
    @JsonKey(name: 'requiresApproval') final bool? requiresApproval,
    @JsonKey(name: 'ticketSchedules') final List<dynamic>? ticketSchedules,
    @JsonKey(name: 'customFields') final List<dynamic>? customFields,
    @JsonKey(name: 'createdAt') final DateTime? createdAt,
    @JsonKey(name: 'updatedAt') final DateTime? updatedAt,
    @JsonKey(name: '__v') final int? v,
  }) = _$TicketIdImpl;

  factory _TicketId.fromJson(Map<String, dynamic> json) =
      _$TicketIdImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String? get id;
  @override
  @JsonKey(name: 'event')
  String? get event;
  @override
  @JsonKey(name: 'about')
  String? get about;
  @override
  @JsonKey(name: 'name')
  String? get name;
  @override
  @JsonKey(name: 'price')
  int? get price;
  @override
  @JsonKey(name: 'status')
  String? get status;
  @override
  @JsonKey(name: 'limit')
  int? get limit;
  @override
  @JsonKey(name: 'purchaseLimit')
  int? get purchaseLimit;
  @override
  @JsonKey(name: 'sold')
  int? get sold;
  @override
  @JsonKey(name: 'unlimited')
  bool? get unlimited;
  @override
  @JsonKey(name: 'inviteOnly')
  bool? get inviteOnly;
  @override
  @JsonKey(name: 'inviteesMessage')
  String? get inviteesMessage;
  @override
  @JsonKey(name: 'transferFees')
  bool? get transferFees;
  @override
  @JsonKey(name: 'ticketType')
  String? get ticketType;
  @override
  @JsonKey(name: 'perks')
  String? get perks;
  @override
  @JsonKey(name: 'requiresApproval')
  bool? get requiresApproval;
  @override
  @JsonKey(name: 'ticketSchedules')
  List<dynamic>? get ticketSchedules;
  @override
  @JsonKey(name: 'customFields')
  List<dynamic>? get customFields;
  @override
  @JsonKey(name: 'createdAt')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  DateTime? get updatedAt;
  @override
  @JsonKey(name: '__v')
  int? get v;

  /// Create a copy of TicketId
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TicketIdImplCopyWith<_$TicketIdImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
