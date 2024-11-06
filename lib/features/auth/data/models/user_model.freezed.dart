// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  @HiveField(0)
  String? get id => throw _privateConstructorUsedError;
  @HiveField(1)
  String? get name => throw _privateConstructorUsedError;
  @HiveField(2)
  String? get email => throw _privateConstructorUsedError;
  @HiveField(3)
  String? get googleId => throw _privateConstructorUsedError;
  @HiveField(4)
  String? get picture => throw _privateConstructorUsedError;
  @HiveField(5)
  bool? get emailVerified => throw _privateConstructorUsedError;
  @HiveField(6)
  bool? get phoneVerified => throw _privateConstructorUsedError;
  @HiveField(7)
  List<String>? get roles => throw _privateConstructorUsedError;
  @HiveField(8)
  bool? get mfaEnabled => throw _privateConstructorUsedError;
  @HiveField(9)
  List<dynamic>? get interests => throw _privateConstructorUsedError;
  @HiveField(10)
  String? get phone => throw _privateConstructorUsedError;
  @HiveField(11)
  String? get bio => throw _privateConstructorUsedError;
  @HiveField(12)
  DateTime? get dateOfBirth => throw _privateConstructorUsedError;
  @HiveField(13)
  bool? get newEventsNearYou => throw _privateConstructorUsedError;
  @HiveField(14)
  bool? get eventsBasedOnInterest => throw _privateConstructorUsedError;
  @HiveField(15)
  bool? get reminders => throw _privateConstructorUsedError;
  @HiveField(16)
  bool? get offersDiscounts => throw _privateConstructorUsedError;
  @HiveField(17)
  bool? get appUpdates => throw _privateConstructorUsedError;
  @HiveField(18)
  String? get userId => throw _privateConstructorUsedError;
  @HiveField(19)
  String? get languagePreference => throw _privateConstructorUsedError;
  @HiveField(20)
  bool? get sharePrivateData => throw _privateConstructorUsedError;
  @HiveField(21)
  bool? get useSystemlanguage => throw _privateConstructorUsedError;

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call(
      {@HiveField(0) String? id,
      @HiveField(1) String? name,
      @HiveField(2) String? email,
      @HiveField(3) String? googleId,
      @HiveField(4) String? picture,
      @HiveField(5) bool? emailVerified,
      @HiveField(6) bool? phoneVerified,
      @HiveField(7) List<String>? roles,
      @HiveField(8) bool? mfaEnabled,
      @HiveField(9) List<dynamic>? interests,
      @HiveField(10) String? phone,
      @HiveField(11) String? bio,
      @HiveField(12) DateTime? dateOfBirth,
      @HiveField(13) bool? newEventsNearYou,
      @HiveField(14) bool? eventsBasedOnInterest,
      @HiveField(15) bool? reminders,
      @HiveField(16) bool? offersDiscounts,
      @HiveField(17) bool? appUpdates,
      @HiveField(18) String? userId,
      @HiveField(19) String? languagePreference,
      @HiveField(20) bool? sharePrivateData,
      @HiveField(21) bool? useSystemlanguage});
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? email = freezed,
    Object? googleId = freezed,
    Object? picture = freezed,
    Object? emailVerified = freezed,
    Object? phoneVerified = freezed,
    Object? roles = freezed,
    Object? mfaEnabled = freezed,
    Object? interests = freezed,
    Object? phone = freezed,
    Object? bio = freezed,
    Object? dateOfBirth = freezed,
    Object? newEventsNearYou = freezed,
    Object? eventsBasedOnInterest = freezed,
    Object? reminders = freezed,
    Object? offersDiscounts = freezed,
    Object? appUpdates = freezed,
    Object? userId = freezed,
    Object? languagePreference = freezed,
    Object? sharePrivateData = freezed,
    Object? useSystemlanguage = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      googleId: freezed == googleId
          ? _value.googleId
          : googleId // ignore: cast_nullable_to_non_nullable
              as String?,
      picture: freezed == picture
          ? _value.picture
          : picture // ignore: cast_nullable_to_non_nullable
              as String?,
      emailVerified: freezed == emailVerified
          ? _value.emailVerified
          : emailVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      phoneVerified: freezed == phoneVerified
          ? _value.phoneVerified
          : phoneVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      roles: freezed == roles
          ? _value.roles
          : roles // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      mfaEnabled: freezed == mfaEnabled
          ? _value.mfaEnabled
          : mfaEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      interests: freezed == interests
          ? _value.interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      dateOfBirth: freezed == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      newEventsNearYou: freezed == newEventsNearYou
          ? _value.newEventsNearYou
          : newEventsNearYou // ignore: cast_nullable_to_non_nullable
              as bool?,
      eventsBasedOnInterest: freezed == eventsBasedOnInterest
          ? _value.eventsBasedOnInterest
          : eventsBasedOnInterest // ignore: cast_nullable_to_non_nullable
              as bool?,
      reminders: freezed == reminders
          ? _value.reminders
          : reminders // ignore: cast_nullable_to_non_nullable
              as bool?,
      offersDiscounts: freezed == offersDiscounts
          ? _value.offersDiscounts
          : offersDiscounts // ignore: cast_nullable_to_non_nullable
              as bool?,
      appUpdates: freezed == appUpdates
          ? _value.appUpdates
          : appUpdates // ignore: cast_nullable_to_non_nullable
              as bool?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      languagePreference: freezed == languagePreference
          ? _value.languagePreference
          : languagePreference // ignore: cast_nullable_to_non_nullable
              as String?,
      sharePrivateData: freezed == sharePrivateData
          ? _value.sharePrivateData
          : sharePrivateData // ignore: cast_nullable_to_non_nullable
              as bool?,
      useSystemlanguage: freezed == useSystemlanguage
          ? _value.useSystemlanguage
          : useSystemlanguage // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
          _$UserModelImpl value, $Res Function(_$UserModelImpl) then) =
      __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@HiveField(0) String? id,
      @HiveField(1) String? name,
      @HiveField(2) String? email,
      @HiveField(3) String? googleId,
      @HiveField(4) String? picture,
      @HiveField(5) bool? emailVerified,
      @HiveField(6) bool? phoneVerified,
      @HiveField(7) List<String>? roles,
      @HiveField(8) bool? mfaEnabled,
      @HiveField(9) List<dynamic>? interests,
      @HiveField(10) String? phone,
      @HiveField(11) String? bio,
      @HiveField(12) DateTime? dateOfBirth,
      @HiveField(13) bool? newEventsNearYou,
      @HiveField(14) bool? eventsBasedOnInterest,
      @HiveField(15) bool? reminders,
      @HiveField(16) bool? offersDiscounts,
      @HiveField(17) bool? appUpdates,
      @HiveField(18) String? userId,
      @HiveField(19) String? languagePreference,
      @HiveField(20) bool? sharePrivateData,
      @HiveField(21) bool? useSystemlanguage});
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
      _$UserModelImpl _value, $Res Function(_$UserModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? email = freezed,
    Object? googleId = freezed,
    Object? picture = freezed,
    Object? emailVerified = freezed,
    Object? phoneVerified = freezed,
    Object? roles = freezed,
    Object? mfaEnabled = freezed,
    Object? interests = freezed,
    Object? phone = freezed,
    Object? bio = freezed,
    Object? dateOfBirth = freezed,
    Object? newEventsNearYou = freezed,
    Object? eventsBasedOnInterest = freezed,
    Object? reminders = freezed,
    Object? offersDiscounts = freezed,
    Object? appUpdates = freezed,
    Object? userId = freezed,
    Object? languagePreference = freezed,
    Object? sharePrivateData = freezed,
    Object? useSystemlanguage = freezed,
  }) {
    return _then(_$UserModelImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      googleId: freezed == googleId
          ? _value.googleId
          : googleId // ignore: cast_nullable_to_non_nullable
              as String?,
      picture: freezed == picture
          ? _value.picture
          : picture // ignore: cast_nullable_to_non_nullable
              as String?,
      emailVerified: freezed == emailVerified
          ? _value.emailVerified
          : emailVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      phoneVerified: freezed == phoneVerified
          ? _value.phoneVerified
          : phoneVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      roles: freezed == roles
          ? _value._roles
          : roles // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      mfaEnabled: freezed == mfaEnabled
          ? _value.mfaEnabled
          : mfaEnabled // ignore: cast_nullable_to_non_nullable
              as bool?,
      interests: freezed == interests
          ? _value._interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      dateOfBirth: freezed == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      newEventsNearYou: freezed == newEventsNearYou
          ? _value.newEventsNearYou
          : newEventsNearYou // ignore: cast_nullable_to_non_nullable
              as bool?,
      eventsBasedOnInterest: freezed == eventsBasedOnInterest
          ? _value.eventsBasedOnInterest
          : eventsBasedOnInterest // ignore: cast_nullable_to_non_nullable
              as bool?,
      reminders: freezed == reminders
          ? _value.reminders
          : reminders // ignore: cast_nullable_to_non_nullable
              as bool?,
      offersDiscounts: freezed == offersDiscounts
          ? _value.offersDiscounts
          : offersDiscounts // ignore: cast_nullable_to_non_nullable
              as bool?,
      appUpdates: freezed == appUpdates
          ? _value.appUpdates
          : appUpdates // ignore: cast_nullable_to_non_nullable
              as bool?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      languagePreference: freezed == languagePreference
          ? _value.languagePreference
          : languagePreference // ignore: cast_nullable_to_non_nullable
              as String?,
      sharePrivateData: freezed == sharePrivateData
          ? _value.sharePrivateData
          : sharePrivateData // ignore: cast_nullable_to_non_nullable
              as bool?,
      useSystemlanguage: freezed == useSystemlanguage
          ? _value.useSystemlanguage
          : useSystemlanguage // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserModelImpl implements _UserModel {
  const _$UserModelImpl(
      {@HiveField(0) this.id,
      @HiveField(1) this.name,
      @HiveField(2) this.email,
      @HiveField(3) this.googleId,
      @HiveField(4) this.picture,
      @HiveField(5) this.emailVerified,
      @HiveField(6) this.phoneVerified,
      @HiveField(7) final List<String>? roles,
      @HiveField(8) this.mfaEnabled,
      @HiveField(9) final List<dynamic>? interests,
      @HiveField(10) this.phone,
      @HiveField(11) this.bio,
      @HiveField(12) this.dateOfBirth,
      @HiveField(13) this.newEventsNearYou,
      @HiveField(14) this.eventsBasedOnInterest,
      @HiveField(15) this.reminders,
      @HiveField(16) this.offersDiscounts,
      @HiveField(17) this.appUpdates,
      @HiveField(18) this.userId,
      @HiveField(19) this.languagePreference,
      @HiveField(20) this.sharePrivateData,
      @HiveField(21) this.useSystemlanguage})
      : _roles = roles,
        _interests = interests;

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  @HiveField(0)
  final String? id;
  @override
  @HiveField(1)
  final String? name;
  @override
  @HiveField(2)
  final String? email;
  @override
  @HiveField(3)
  final String? googleId;
  @override
  @HiveField(4)
  final String? picture;
  @override
  @HiveField(5)
  final bool? emailVerified;
  @override
  @HiveField(6)
  final bool? phoneVerified;
  final List<String>? _roles;
  @override
  @HiveField(7)
  List<String>? get roles {
    final value = _roles;
    if (value == null) return null;
    if (_roles is EqualUnmodifiableListView) return _roles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @HiveField(8)
  final bool? mfaEnabled;
  final List<dynamic>? _interests;
  @override
  @HiveField(9)
  List<dynamic>? get interests {
    final value = _interests;
    if (value == null) return null;
    if (_interests is EqualUnmodifiableListView) return _interests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @HiveField(10)
  final String? phone;
  @override
  @HiveField(11)
  final String? bio;
  @override
  @HiveField(12)
  final DateTime? dateOfBirth;
  @override
  @HiveField(13)
  final bool? newEventsNearYou;
  @override
  @HiveField(14)
  final bool? eventsBasedOnInterest;
  @override
  @HiveField(15)
  final bool? reminders;
  @override
  @HiveField(16)
  final bool? offersDiscounts;
  @override
  @HiveField(17)
  final bool? appUpdates;
  @override
  @HiveField(18)
  final String? userId;
  @override
  @HiveField(19)
  final String? languagePreference;
  @override
  @HiveField(20)
  final bool? sharePrivateData;
  @override
  @HiveField(21)
  final bool? useSystemlanguage;

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, email: $email, googleId: $googleId, picture: $picture, emailVerified: $emailVerified, phoneVerified: $phoneVerified, roles: $roles, mfaEnabled: $mfaEnabled, interests: $interests, phone: $phone, bio: $bio, dateOfBirth: $dateOfBirth, newEventsNearYou: $newEventsNearYou, eventsBasedOnInterest: $eventsBasedOnInterest, reminders: $reminders, offersDiscounts: $offersDiscounts, appUpdates: $appUpdates, userId: $userId, languagePreference: $languagePreference, sharePrivateData: $sharePrivateData, useSystemlanguage: $useSystemlanguage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.googleId, googleId) ||
                other.googleId == googleId) &&
            (identical(other.picture, picture) || other.picture == picture) &&
            (identical(other.emailVerified, emailVerified) ||
                other.emailVerified == emailVerified) &&
            (identical(other.phoneVerified, phoneVerified) ||
                other.phoneVerified == phoneVerified) &&
            const DeepCollectionEquality().equals(other._roles, _roles) &&
            (identical(other.mfaEnabled, mfaEnabled) ||
                other.mfaEnabled == mfaEnabled) &&
            const DeepCollectionEquality()
                .equals(other._interests, _interests) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.newEventsNearYou, newEventsNearYou) ||
                other.newEventsNearYou == newEventsNearYou) &&
            (identical(other.eventsBasedOnInterest, eventsBasedOnInterest) ||
                other.eventsBasedOnInterest == eventsBasedOnInterest) &&
            (identical(other.reminders, reminders) ||
                other.reminders == reminders) &&
            (identical(other.offersDiscounts, offersDiscounts) ||
                other.offersDiscounts == offersDiscounts) &&
            (identical(other.appUpdates, appUpdates) ||
                other.appUpdates == appUpdates) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.languagePreference, languagePreference) ||
                other.languagePreference == languagePreference) &&
            (identical(other.sharePrivateData, sharePrivateData) ||
                other.sharePrivateData == sharePrivateData) &&
            (identical(other.useSystemlanguage, useSystemlanguage) ||
                other.useSystemlanguage == useSystemlanguage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        name,
        email,
        googleId,
        picture,
        emailVerified,
        phoneVerified,
        const DeepCollectionEquality().hash(_roles),
        mfaEnabled,
        const DeepCollectionEquality().hash(_interests),
        phone,
        bio,
        dateOfBirth,
        newEventsNearYou,
        eventsBasedOnInterest,
        reminders,
        offersDiscounts,
        appUpdates,
        userId,
        languagePreference,
        sharePrivateData,
        useSystemlanguage
      ]);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(
      this,
    );
  }
}

abstract class _UserModel implements UserModel {
  const factory _UserModel(
      {@HiveField(0) final String? id,
      @HiveField(1) final String? name,
      @HiveField(2) final String? email,
      @HiveField(3) final String? googleId,
      @HiveField(4) final String? picture,
      @HiveField(5) final bool? emailVerified,
      @HiveField(6) final bool? phoneVerified,
      @HiveField(7) final List<String>? roles,
      @HiveField(8) final bool? mfaEnabled,
      @HiveField(9) final List<dynamic>? interests,
      @HiveField(10) final String? phone,
      @HiveField(11) final String? bio,
      @HiveField(12) final DateTime? dateOfBirth,
      @HiveField(13) final bool? newEventsNearYou,
      @HiveField(14) final bool? eventsBasedOnInterest,
      @HiveField(15) final bool? reminders,
      @HiveField(16) final bool? offersDiscounts,
      @HiveField(17) final bool? appUpdates,
      @HiveField(18) final String? userId,
      @HiveField(19) final String? languagePreference,
      @HiveField(20) final bool? sharePrivateData,
      @HiveField(21) final bool? useSystemlanguage}) = _$UserModelImpl;

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  @HiveField(0)
  String? get id;
  @override
  @HiveField(1)
  String? get name;
  @override
  @HiveField(2)
  String? get email;
  @override
  @HiveField(3)
  String? get googleId;
  @override
  @HiveField(4)
  String? get picture;
  @override
  @HiveField(5)
  bool? get emailVerified;
  @override
  @HiveField(6)
  bool? get phoneVerified;
  @override
  @HiveField(7)
  List<String>? get roles;
  @override
  @HiveField(8)
  bool? get mfaEnabled;
  @override
  @HiveField(9)
  List<dynamic>? get interests;
  @override
  @HiveField(10)
  String? get phone;
  @override
  @HiveField(11)
  String? get bio;
  @override
  @HiveField(12)
  DateTime? get dateOfBirth;
  @override
  @HiveField(13)
  bool? get newEventsNearYou;
  @override
  @HiveField(14)
  bool? get eventsBasedOnInterest;
  @override
  @HiveField(15)
  bool? get reminders;
  @override
  @HiveField(16)
  bool? get offersDiscounts;
  @override
  @HiveField(17)
  bool? get appUpdates;
  @override
  @HiveField(18)
  String? get userId;
  @override
  @HiveField(19)
  String? get languagePreference;
  @override
  @HiveField(20)
  bool? get sharePrivateData;
  @override
  @HiveField(21)
  bool? get useSystemlanguage;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
