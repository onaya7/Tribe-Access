// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AuthModel _$AuthModelFromJson(Map<String, dynamic> json) {
  return _AuthModel.fromJson(json);
}

/// @nodoc
mixin _$AuthModel {
  @JsonKey(name: 'user')
  User? get user => throw _privateConstructorUsedError;
  @JsonKey(name: 'userPreference')
  UserPreference? get userPreference => throw _privateConstructorUsedError;
  @JsonKey(name: 'authToken')
  String? get authToken => throw _privateConstructorUsedError;

  /// Serializes this AuthModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthModelCopyWith<AuthModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthModelCopyWith<$Res> {
  factory $AuthModelCopyWith(AuthModel value, $Res Function(AuthModel) then) =
      _$AuthModelCopyWithImpl<$Res, AuthModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'user') User? user,
      @JsonKey(name: 'userPreference') UserPreference? userPreference,
      @JsonKey(name: 'authToken') String? authToken});

  $UserCopyWith<$Res>? get user;
  $UserPreferenceCopyWith<$Res>? get userPreference;
}

/// @nodoc
class _$AuthModelCopyWithImpl<$Res, $Val extends AuthModel>
    implements $AuthModelCopyWith<$Res> {
  _$AuthModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = freezed,
    Object? userPreference = freezed,
    Object? authToken = freezed,
  }) {
    return _then(_value.copyWith(
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      userPreference: freezed == userPreference
          ? _value.userPreference
          : userPreference // ignore: cast_nullable_to_non_nullable
              as UserPreference?,
      authToken: freezed == authToken
          ? _value.authToken
          : authToken // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserPreferenceCopyWith<$Res>? get userPreference {
    if (_value.userPreference == null) {
      return null;
    }

    return $UserPreferenceCopyWith<$Res>(_value.userPreference!, (value) {
      return _then(_value.copyWith(userPreference: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AuthModelImplCopyWith<$Res>
    implements $AuthModelCopyWith<$Res> {
  factory _$$AuthModelImplCopyWith(
          _$AuthModelImpl value, $Res Function(_$AuthModelImpl) then) =
      __$$AuthModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'user') User? user,
      @JsonKey(name: 'userPreference') UserPreference? userPreference,
      @JsonKey(name: 'authToken') String? authToken});

  @override
  $UserCopyWith<$Res>? get user;
  @override
  $UserPreferenceCopyWith<$Res>? get userPreference;
}

/// @nodoc
class __$$AuthModelImplCopyWithImpl<$Res>
    extends _$AuthModelCopyWithImpl<$Res, _$AuthModelImpl>
    implements _$$AuthModelImplCopyWith<$Res> {
  __$$AuthModelImplCopyWithImpl(
      _$AuthModelImpl _value, $Res Function(_$AuthModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = freezed,
    Object? userPreference = freezed,
    Object? authToken = freezed,
  }) {
    return _then(_$AuthModelImpl(
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      userPreference: freezed == userPreference
          ? _value.userPreference
          : userPreference // ignore: cast_nullable_to_non_nullable
              as UserPreference?,
      authToken: freezed == authToken
          ? _value.authToken
          : authToken // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthModelImpl implements _AuthModel {
  const _$AuthModelImpl(
      {@JsonKey(name: 'user') this.user,
      @JsonKey(name: 'userPreference') this.userPreference,
      @JsonKey(name: 'authToken') this.authToken});

  factory _$AuthModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthModelImplFromJson(json);

  @override
  @JsonKey(name: 'user')
  final User? user;
  @override
  @JsonKey(name: 'userPreference')
  final UserPreference? userPreference;
  @override
  @JsonKey(name: 'authToken')
  final String? authToken;

  @override
  String toString() {
    return 'AuthModel(user: $user, userPreference: $userPreference, authToken: $authToken)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthModelImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.userPreference, userPreference) ||
                other.userPreference == userPreference) &&
            (identical(other.authToken, authToken) ||
                other.authToken == authToken));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, user, userPreference, authToken);

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthModelImplCopyWith<_$AuthModelImpl> get copyWith =>
      __$$AuthModelImplCopyWithImpl<_$AuthModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthModelImplToJson(
      this,
    );
  }
}

abstract class _AuthModel implements AuthModel {
  const factory _AuthModel(
      {@JsonKey(name: 'user') final User? user,
      @JsonKey(name: 'userPreference') final UserPreference? userPreference,
      @JsonKey(name: 'authToken') final String? authToken}) = _$AuthModelImpl;

  factory _AuthModel.fromJson(Map<String, dynamic> json) =
      _$AuthModelImpl.fromJson;

  @override
  @JsonKey(name: 'user')
  User? get user;
  @override
  @JsonKey(name: 'userPreference')
  UserPreference? get userPreference;
  @override
  @JsonKey(name: 'authToken')
  String? get authToken;

  /// Create a copy of AuthModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthModelImplCopyWith<_$AuthModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  @JsonKey(name: '_id')
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'email')
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'googleId')
  String? get googleId => throw _privateConstructorUsedError;
  @JsonKey(name: 'picture')
  String? get picture => throw _privateConstructorUsedError;
  @JsonKey(name: 'emailVerified')
  bool? get emailVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'phoneVerified')
  bool? get phoneVerified => throw _privateConstructorUsedError;
  @JsonKey(name: 'roles')
  List<String>? get roles => throw _privateConstructorUsedError;
  @JsonKey(name: 'mfaEnabled')
  bool? get mfaEnabled => throw _privateConstructorUsedError;
  @JsonKey(name: 'interests')
  List<dynamic>? get interests => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdAt')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updatedAt')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: '__v')
  int? get v => throw _privateConstructorUsedError;
  @JsonKey(name: 'phone')
  String? get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'bio')
  String? get bio => throw _privateConstructorUsedError;
  @JsonKey(name: 'dateOfBirth')
  DateTime? get dateOfBirth => throw _privateConstructorUsedError;

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String? id,
      @JsonKey(name: 'name') String? name,
      @JsonKey(name: 'email') String? email,
      @JsonKey(name: 'googleId') String? googleId,
      @JsonKey(name: 'picture') String? picture,
      @JsonKey(name: 'emailVerified') bool? emailVerified,
      @JsonKey(name: 'phoneVerified') bool? phoneVerified,
      @JsonKey(name: 'roles') List<String>? roles,
      @JsonKey(name: 'mfaEnabled') bool? mfaEnabled,
      @JsonKey(name: 'interests') List<dynamic>? interests,
      @JsonKey(name: 'createdAt') DateTime? createdAt,
      @JsonKey(name: 'updatedAt') DateTime? updatedAt,
      @JsonKey(name: '__v') int? v,
      @JsonKey(name: 'phone') String? phone,
      @JsonKey(name: 'bio') String? bio,
      @JsonKey(name: 'dateOfBirth') DateTime? dateOfBirth});
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of User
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
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? v = freezed,
    Object? phone = freezed,
    Object? bio = freezed,
    Object? dateOfBirth = freezed,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
          _$UserImpl value, $Res Function(_$UserImpl) then) =
      __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: '_id') String? id,
      @JsonKey(name: 'name') String? name,
      @JsonKey(name: 'email') String? email,
      @JsonKey(name: 'googleId') String? googleId,
      @JsonKey(name: 'picture') String? picture,
      @JsonKey(name: 'emailVerified') bool? emailVerified,
      @JsonKey(name: 'phoneVerified') bool? phoneVerified,
      @JsonKey(name: 'roles') List<String>? roles,
      @JsonKey(name: 'mfaEnabled') bool? mfaEnabled,
      @JsonKey(name: 'interests') List<dynamic>? interests,
      @JsonKey(name: 'createdAt') DateTime? createdAt,
      @JsonKey(name: 'updatedAt') DateTime? updatedAt,
      @JsonKey(name: '__v') int? v,
      @JsonKey(name: 'phone') String? phone,
      @JsonKey(name: 'bio') String? bio,
      @JsonKey(name: 'dateOfBirth') DateTime? dateOfBirth});
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
      : super(_value, _then);

  /// Create a copy of User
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
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? v = freezed,
    Object? phone = freezed,
    Object? bio = freezed,
    Object? dateOfBirth = freezed,
  }) {
    return _then(_$UserImpl(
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserImpl implements _User {
  const _$UserImpl(
      {@JsonKey(name: '_id') this.id,
      @JsonKey(name: 'name') this.name,
      @JsonKey(name: 'email') this.email,
      @JsonKey(name: 'googleId') this.googleId,
      @JsonKey(name: 'picture') this.picture,
      @JsonKey(name: 'emailVerified') this.emailVerified,
      @JsonKey(name: 'phoneVerified') this.phoneVerified,
      @JsonKey(name: 'roles') final List<String>? roles,
      @JsonKey(name: 'mfaEnabled') this.mfaEnabled,
      @JsonKey(name: 'interests') final List<dynamic>? interests,
      @JsonKey(name: 'createdAt') this.createdAt,
      @JsonKey(name: 'updatedAt') this.updatedAt,
      @JsonKey(name: '__v') this.v,
      @JsonKey(name: 'phone') this.phone,
      @JsonKey(name: 'bio') this.bio,
      @JsonKey(name: 'dateOfBirth') this.dateOfBirth})
      : _roles = roles,
        _interests = interests;

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String? id;
  @override
  @JsonKey(name: 'name')
  final String? name;
  @override
  @JsonKey(name: 'email')
  final String? email;
  @override
  @JsonKey(name: 'googleId')
  final String? googleId;
  @override
  @JsonKey(name: 'picture')
  final String? picture;
  @override
  @JsonKey(name: 'emailVerified')
  final bool? emailVerified;
  @override
  @JsonKey(name: 'phoneVerified')
  final bool? phoneVerified;
  final List<String>? _roles;
  @override
  @JsonKey(name: 'roles')
  List<String>? get roles {
    final value = _roles;
    if (value == null) return null;
    if (_roles is EqualUnmodifiableListView) return _roles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'mfaEnabled')
  final bool? mfaEnabled;
  final List<dynamic>? _interests;
  @override
  @JsonKey(name: 'interests')
  List<dynamic>? get interests {
    final value = _interests;
    if (value == null) return null;
    if (_interests is EqualUnmodifiableListView) return _interests;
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
  @JsonKey(name: 'phone')
  final String? phone;
  @override
  @JsonKey(name: 'bio')
  final String? bio;
  @override
  @JsonKey(name: 'dateOfBirth')
  final DateTime? dateOfBirth;

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, googleId: $googleId, picture: $picture, emailVerified: $emailVerified, phoneVerified: $phoneVerified, roles: $roles, mfaEnabled: $mfaEnabled, interests: $interests, createdAt: $createdAt, updatedAt: $updatedAt, v: $v, phone: $phone, bio: $bio, dateOfBirth: $dateOfBirth)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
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
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.v, v) || other.v == v) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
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
      createdAt,
      updatedAt,
      v,
      phone,
      bio,
      dateOfBirth);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(
      this,
    );
  }
}

abstract class _User implements User {
  const factory _User(
      {@JsonKey(name: '_id') final String? id,
      @JsonKey(name: 'name') final String? name,
      @JsonKey(name: 'email') final String? email,
      @JsonKey(name: 'googleId') final String? googleId,
      @JsonKey(name: 'picture') final String? picture,
      @JsonKey(name: 'emailVerified') final bool? emailVerified,
      @JsonKey(name: 'phoneVerified') final bool? phoneVerified,
      @JsonKey(name: 'roles') final List<String>? roles,
      @JsonKey(name: 'mfaEnabled') final bool? mfaEnabled,
      @JsonKey(name: 'interests') final List<dynamic>? interests,
      @JsonKey(name: 'createdAt') final DateTime? createdAt,
      @JsonKey(name: 'updatedAt') final DateTime? updatedAt,
      @JsonKey(name: '__v') final int? v,
      @JsonKey(name: 'phone') final String? phone,
      @JsonKey(name: 'bio') final String? bio,
      @JsonKey(name: 'dateOfBirth') final DateTime? dateOfBirth}) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String? get id;
  @override
  @JsonKey(name: 'name')
  String? get name;
  @override
  @JsonKey(name: 'email')
  String? get email;
  @override
  @JsonKey(name: 'googleId')
  String? get googleId;
  @override
  @JsonKey(name: 'picture')
  String? get picture;
  @override
  @JsonKey(name: 'emailVerified')
  bool? get emailVerified;
  @override
  @JsonKey(name: 'phoneVerified')
  bool? get phoneVerified;
  @override
  @JsonKey(name: 'roles')
  List<String>? get roles;
  @override
  @JsonKey(name: 'mfaEnabled')
  bool? get mfaEnabled;
  @override
  @JsonKey(name: 'interests')
  List<dynamic>? get interests;
  @override
  @JsonKey(name: 'createdAt')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  DateTime? get updatedAt;
  @override
  @JsonKey(name: '__v')
  int? get v;
  @override
  @JsonKey(name: 'phone')
  String? get phone;
  @override
  @JsonKey(name: 'bio')
  String? get bio;
  @override
  @JsonKey(name: 'dateOfBirth')
  DateTime? get dateOfBirth;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserPreferenceModel _$UserPreferenceModelFromJson(Map<String, dynamic> json) {
  return _UserPreferenceModel.fromJson(json);
}

/// @nodoc
mixin _$UserPreferenceModel {
  @JsonKey(name: 'userPreference')
  UserPreference? get userPreference => throw _privateConstructorUsedError;

  /// Serializes this UserPreferenceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserPreferenceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserPreferenceModelCopyWith<UserPreferenceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserPreferenceModelCopyWith<$Res> {
  factory $UserPreferenceModelCopyWith(
          UserPreferenceModel value, $Res Function(UserPreferenceModel) then) =
      _$UserPreferenceModelCopyWithImpl<$Res, UserPreferenceModel>;
  @useResult
  $Res call({@JsonKey(name: 'userPreference') UserPreference? userPreference});

  $UserPreferenceCopyWith<$Res>? get userPreference;
}

/// @nodoc
class _$UserPreferenceModelCopyWithImpl<$Res, $Val extends UserPreferenceModel>
    implements $UserPreferenceModelCopyWith<$Res> {
  _$UserPreferenceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserPreferenceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userPreference = freezed,
  }) {
    return _then(_value.copyWith(
      userPreference: freezed == userPreference
          ? _value.userPreference
          : userPreference // ignore: cast_nullable_to_non_nullable
              as UserPreference?,
    ) as $Val);
  }

  /// Create a copy of UserPreferenceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserPreferenceCopyWith<$Res>? get userPreference {
    if (_value.userPreference == null) {
      return null;
    }

    return $UserPreferenceCopyWith<$Res>(_value.userPreference!, (value) {
      return _then(_value.copyWith(userPreference: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserPreferenceModelImplCopyWith<$Res>
    implements $UserPreferenceModelCopyWith<$Res> {
  factory _$$UserPreferenceModelImplCopyWith(_$UserPreferenceModelImpl value,
          $Res Function(_$UserPreferenceModelImpl) then) =
      __$$UserPreferenceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'userPreference') UserPreference? userPreference});

  @override
  $UserPreferenceCopyWith<$Res>? get userPreference;
}

/// @nodoc
class __$$UserPreferenceModelImplCopyWithImpl<$Res>
    extends _$UserPreferenceModelCopyWithImpl<$Res, _$UserPreferenceModelImpl>
    implements _$$UserPreferenceModelImplCopyWith<$Res> {
  __$$UserPreferenceModelImplCopyWithImpl(_$UserPreferenceModelImpl _value,
      $Res Function(_$UserPreferenceModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserPreferenceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userPreference = freezed,
  }) {
    return _then(_$UserPreferenceModelImpl(
      userPreference: freezed == userPreference
          ? _value.userPreference
          : userPreference // ignore: cast_nullable_to_non_nullable
              as UserPreference?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserPreferenceModelImpl implements _UserPreferenceModel {
  const _$UserPreferenceModelImpl(
      {@JsonKey(name: 'userPreference') this.userPreference});

  factory _$UserPreferenceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserPreferenceModelImplFromJson(json);

  @override
  @JsonKey(name: 'userPreference')
  final UserPreference? userPreference;

  @override
  String toString() {
    return 'UserPreferenceModel(userPreference: $userPreference)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserPreferenceModelImpl &&
            (identical(other.userPreference, userPreference) ||
                other.userPreference == userPreference));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userPreference);

  /// Create a copy of UserPreferenceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserPreferenceModelImplCopyWith<_$UserPreferenceModelImpl> get copyWith =>
      __$$UserPreferenceModelImplCopyWithImpl<_$UserPreferenceModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserPreferenceModelImplToJson(
      this,
    );
  }
}

abstract class _UserPreferenceModel implements UserPreferenceModel {
  const factory _UserPreferenceModel(
      {@JsonKey(name: 'userPreference')
      final UserPreference? userPreference}) = _$UserPreferenceModelImpl;

  factory _UserPreferenceModel.fromJson(Map<String, dynamic> json) =
      _$UserPreferenceModelImpl.fromJson;

  @override
  @JsonKey(name: 'userPreference')
  UserPreference? get userPreference;

  /// Create a copy of UserPreferenceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserPreferenceModelImplCopyWith<_$UserPreferenceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserPreference _$UserPreferenceFromJson(Map<String, dynamic> json) {
  return _UserPreference.fromJson(json);
}

/// @nodoc
mixin _$UserPreference {
  @JsonKey(name: 'notificationPreferences')
  NotificationPreferences? get notificationPreferences =>
      throw _privateConstructorUsedError;
  @JsonKey(name: '_id')
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'userId')
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'languagePreference')
  String? get languagePreference => throw _privateConstructorUsedError;
  @JsonKey(name: 'sharePrivateData')
  bool? get sharePrivateData => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdAt')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updatedAt')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: '__v')
  int? get v => throw _privateConstructorUsedError;

  /// Serializes this UserPreference to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserPreference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserPreferenceCopyWith<UserPreference> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserPreferenceCopyWith<$Res> {
  factory $UserPreferenceCopyWith(
          UserPreference value, $Res Function(UserPreference) then) =
      _$UserPreferenceCopyWithImpl<$Res, UserPreference>;
  @useResult
  $Res call(
      {@JsonKey(name: 'notificationPreferences')
      NotificationPreferences? notificationPreferences,
      @JsonKey(name: '_id') String? id,
      @JsonKey(name: 'userId') String? userId,
      @JsonKey(name: 'languagePreference') String? languagePreference,
      @JsonKey(name: 'sharePrivateData') bool? sharePrivateData,
      @JsonKey(name: 'createdAt') DateTime? createdAt,
      @JsonKey(name: 'updatedAt') DateTime? updatedAt,
      @JsonKey(name: '__v') int? v});

  $NotificationPreferencesCopyWith<$Res>? get notificationPreferences;
}

/// @nodoc
class _$UserPreferenceCopyWithImpl<$Res, $Val extends UserPreference>
    implements $UserPreferenceCopyWith<$Res> {
  _$UserPreferenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserPreference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notificationPreferences = freezed,
    Object? id = freezed,
    Object? userId = freezed,
    Object? languagePreference = freezed,
    Object? sharePrivateData = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? v = freezed,
  }) {
    return _then(_value.copyWith(
      notificationPreferences: freezed == notificationPreferences
          ? _value.notificationPreferences
          : notificationPreferences // ignore: cast_nullable_to_non_nullable
              as NotificationPreferences?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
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
    ) as $Val);
  }

  /// Create a copy of UserPreference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NotificationPreferencesCopyWith<$Res>? get notificationPreferences {
    if (_value.notificationPreferences == null) {
      return null;
    }

    return $NotificationPreferencesCopyWith<$Res>(
        _value.notificationPreferences!, (value) {
      return _then(_value.copyWith(notificationPreferences: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserPreferenceImplCopyWith<$Res>
    implements $UserPreferenceCopyWith<$Res> {
  factory _$$UserPreferenceImplCopyWith(_$UserPreferenceImpl value,
          $Res Function(_$UserPreferenceImpl) then) =
      __$$UserPreferenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'notificationPreferences')
      NotificationPreferences? notificationPreferences,
      @JsonKey(name: '_id') String? id,
      @JsonKey(name: 'userId') String? userId,
      @JsonKey(name: 'languagePreference') String? languagePreference,
      @JsonKey(name: 'sharePrivateData') bool? sharePrivateData,
      @JsonKey(name: 'createdAt') DateTime? createdAt,
      @JsonKey(name: 'updatedAt') DateTime? updatedAt,
      @JsonKey(name: '__v') int? v});

  @override
  $NotificationPreferencesCopyWith<$Res>? get notificationPreferences;
}

/// @nodoc
class __$$UserPreferenceImplCopyWithImpl<$Res>
    extends _$UserPreferenceCopyWithImpl<$Res, _$UserPreferenceImpl>
    implements _$$UserPreferenceImplCopyWith<$Res> {
  __$$UserPreferenceImplCopyWithImpl(
      _$UserPreferenceImpl _value, $Res Function(_$UserPreferenceImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserPreference
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notificationPreferences = freezed,
    Object? id = freezed,
    Object? userId = freezed,
    Object? languagePreference = freezed,
    Object? sharePrivateData = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? v = freezed,
  }) {
    return _then(_$UserPreferenceImpl(
      notificationPreferences: freezed == notificationPreferences
          ? _value.notificationPreferences
          : notificationPreferences // ignore: cast_nullable_to_non_nullable
              as NotificationPreferences?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserPreferenceImpl implements _UserPreference {
  const _$UserPreferenceImpl(
      {@JsonKey(name: 'notificationPreferences') this.notificationPreferences,
      @JsonKey(name: '_id') this.id,
      @JsonKey(name: 'userId') this.userId,
      @JsonKey(name: 'languagePreference') this.languagePreference,
      @JsonKey(name: 'sharePrivateData') this.sharePrivateData,
      @JsonKey(name: 'createdAt') this.createdAt,
      @JsonKey(name: 'updatedAt') this.updatedAt,
      @JsonKey(name: '__v') this.v});

  factory _$UserPreferenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserPreferenceImplFromJson(json);

  @override
  @JsonKey(name: 'notificationPreferences')
  final NotificationPreferences? notificationPreferences;
  @override
  @JsonKey(name: '_id')
  final String? id;
  @override
  @JsonKey(name: 'userId')
  final String? userId;
  @override
  @JsonKey(name: 'languagePreference')
  final String? languagePreference;
  @override
  @JsonKey(name: 'sharePrivateData')
  final bool? sharePrivateData;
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
    return 'UserPreference(notificationPreferences: $notificationPreferences, id: $id, userId: $userId, languagePreference: $languagePreference, sharePrivateData: $sharePrivateData, createdAt: $createdAt, updatedAt: $updatedAt, v: $v)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserPreferenceImpl &&
            (identical(
                    other.notificationPreferences, notificationPreferences) ||
                other.notificationPreferences == notificationPreferences) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.languagePreference, languagePreference) ||
                other.languagePreference == languagePreference) &&
            (identical(other.sharePrivateData, sharePrivateData) ||
                other.sharePrivateData == sharePrivateData) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.v, v) || other.v == v));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, notificationPreferences, id,
      userId, languagePreference, sharePrivateData, createdAt, updatedAt, v);

  /// Create a copy of UserPreference
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserPreferenceImplCopyWith<_$UserPreferenceImpl> get copyWith =>
      __$$UserPreferenceImplCopyWithImpl<_$UserPreferenceImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserPreferenceImplToJson(
      this,
    );
  }
}

abstract class _UserPreference implements UserPreference {
  const factory _UserPreference(
      {@JsonKey(name: 'notificationPreferences')
      final NotificationPreferences? notificationPreferences,
      @JsonKey(name: '_id') final String? id,
      @JsonKey(name: 'userId') final String? userId,
      @JsonKey(name: 'languagePreference') final String? languagePreference,
      @JsonKey(name: 'sharePrivateData') final bool? sharePrivateData,
      @JsonKey(name: 'createdAt') final DateTime? createdAt,
      @JsonKey(name: 'updatedAt') final DateTime? updatedAt,
      @JsonKey(name: '__v') final int? v}) = _$UserPreferenceImpl;

  factory _UserPreference.fromJson(Map<String, dynamic> json) =
      _$UserPreferenceImpl.fromJson;

  @override
  @JsonKey(name: 'notificationPreferences')
  NotificationPreferences? get notificationPreferences;
  @override
  @JsonKey(name: '_id')
  String? get id;
  @override
  @JsonKey(name: 'userId')
  String? get userId;
  @override
  @JsonKey(name: 'languagePreference')
  String? get languagePreference;
  @override
  @JsonKey(name: 'sharePrivateData')
  bool? get sharePrivateData;
  @override
  @JsonKey(name: 'createdAt')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  DateTime? get updatedAt;
  @override
  @JsonKey(name: '__v')
  int? get v;

  /// Create a copy of UserPreference
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserPreferenceImplCopyWith<_$UserPreferenceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NotificationPreferences _$NotificationPreferencesFromJson(
    Map<String, dynamic> json) {
  return _NotificationPreferences.fromJson(json);
}

/// @nodoc
mixin _$NotificationPreferences {
  @JsonKey(name: 'newEventsNearYou')
  bool? get newEventsNearYou => throw _privateConstructorUsedError;
  @JsonKey(name: 'eventsBasedOnInterest')
  bool? get eventsBasedOnInterest => throw _privateConstructorUsedError;
  @JsonKey(name: 'reminders')
  bool? get reminders => throw _privateConstructorUsedError;
  @JsonKey(name: 'offersDiscounts')
  bool? get offersDiscounts => throw _privateConstructorUsedError;
  @JsonKey(name: 'appUpdates')
  bool? get appUpdates => throw _privateConstructorUsedError;

  /// Serializes this NotificationPreferences to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationPreferencesCopyWith<NotificationPreferences> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationPreferencesCopyWith<$Res> {
  factory $NotificationPreferencesCopyWith(NotificationPreferences value,
          $Res Function(NotificationPreferences) then) =
      _$NotificationPreferencesCopyWithImpl<$Res, NotificationPreferences>;
  @useResult
  $Res call(
      {@JsonKey(name: 'newEventsNearYou') bool? newEventsNearYou,
      @JsonKey(name: 'eventsBasedOnInterest') bool? eventsBasedOnInterest,
      @JsonKey(name: 'reminders') bool? reminders,
      @JsonKey(name: 'offersDiscounts') bool? offersDiscounts,
      @JsonKey(name: 'appUpdates') bool? appUpdates});
}

/// @nodoc
class _$NotificationPreferencesCopyWithImpl<$Res,
        $Val extends NotificationPreferences>
    implements $NotificationPreferencesCopyWith<$Res> {
  _$NotificationPreferencesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? newEventsNearYou = freezed,
    Object? eventsBasedOnInterest = freezed,
    Object? reminders = freezed,
    Object? offersDiscounts = freezed,
    Object? appUpdates = freezed,
  }) {
    return _then(_value.copyWith(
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NotificationPreferencesImplCopyWith<$Res>
    implements $NotificationPreferencesCopyWith<$Res> {
  factory _$$NotificationPreferencesImplCopyWith(
          _$NotificationPreferencesImpl value,
          $Res Function(_$NotificationPreferencesImpl) then) =
      __$$NotificationPreferencesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'newEventsNearYou') bool? newEventsNearYou,
      @JsonKey(name: 'eventsBasedOnInterest') bool? eventsBasedOnInterest,
      @JsonKey(name: 'reminders') bool? reminders,
      @JsonKey(name: 'offersDiscounts') bool? offersDiscounts,
      @JsonKey(name: 'appUpdates') bool? appUpdates});
}

/// @nodoc
class __$$NotificationPreferencesImplCopyWithImpl<$Res>
    extends _$NotificationPreferencesCopyWithImpl<$Res,
        _$NotificationPreferencesImpl>
    implements _$$NotificationPreferencesImplCopyWith<$Res> {
  __$$NotificationPreferencesImplCopyWithImpl(
      _$NotificationPreferencesImpl _value,
      $Res Function(_$NotificationPreferencesImpl) _then)
      : super(_value, _then);

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? newEventsNearYou = freezed,
    Object? eventsBasedOnInterest = freezed,
    Object? reminders = freezed,
    Object? offersDiscounts = freezed,
    Object? appUpdates = freezed,
  }) {
    return _then(_$NotificationPreferencesImpl(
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationPreferencesImpl implements _NotificationPreferences {
  const _$NotificationPreferencesImpl(
      {@JsonKey(name: 'newEventsNearYou') this.newEventsNearYou,
      @JsonKey(name: 'eventsBasedOnInterest') this.eventsBasedOnInterest,
      @JsonKey(name: 'reminders') this.reminders,
      @JsonKey(name: 'offersDiscounts') this.offersDiscounts,
      @JsonKey(name: 'appUpdates') this.appUpdates});

  factory _$NotificationPreferencesImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationPreferencesImplFromJson(json);

  @override
  @JsonKey(name: 'newEventsNearYou')
  final bool? newEventsNearYou;
  @override
  @JsonKey(name: 'eventsBasedOnInterest')
  final bool? eventsBasedOnInterest;
  @override
  @JsonKey(name: 'reminders')
  final bool? reminders;
  @override
  @JsonKey(name: 'offersDiscounts')
  final bool? offersDiscounts;
  @override
  @JsonKey(name: 'appUpdates')
  final bool? appUpdates;

  @override
  String toString() {
    return 'NotificationPreferences(newEventsNearYou: $newEventsNearYou, eventsBasedOnInterest: $eventsBasedOnInterest, reminders: $reminders, offersDiscounts: $offersDiscounts, appUpdates: $appUpdates)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationPreferencesImpl &&
            (identical(other.newEventsNearYou, newEventsNearYou) ||
                other.newEventsNearYou == newEventsNearYou) &&
            (identical(other.eventsBasedOnInterest, eventsBasedOnInterest) ||
                other.eventsBasedOnInterest == eventsBasedOnInterest) &&
            (identical(other.reminders, reminders) ||
                other.reminders == reminders) &&
            (identical(other.offersDiscounts, offersDiscounts) ||
                other.offersDiscounts == offersDiscounts) &&
            (identical(other.appUpdates, appUpdates) ||
                other.appUpdates == appUpdates));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, newEventsNearYou,
      eventsBasedOnInterest, reminders, offersDiscounts, appUpdates);

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationPreferencesImplCopyWith<_$NotificationPreferencesImpl>
      get copyWith => __$$NotificationPreferencesImplCopyWithImpl<
          _$NotificationPreferencesImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationPreferencesImplToJson(
      this,
    );
  }
}

abstract class _NotificationPreferences implements NotificationPreferences {
  const factory _NotificationPreferences(
      {@JsonKey(name: 'newEventsNearYou') final bool? newEventsNearYou,
      @JsonKey(name: 'eventsBasedOnInterest') final bool? eventsBasedOnInterest,
      @JsonKey(name: 'reminders') final bool? reminders,
      @JsonKey(name: 'offersDiscounts') final bool? offersDiscounts,
      @JsonKey(name: 'appUpdates')
      final bool? appUpdates}) = _$NotificationPreferencesImpl;

  factory _NotificationPreferences.fromJson(Map<String, dynamic> json) =
      _$NotificationPreferencesImpl.fromJson;

  @override
  @JsonKey(name: 'newEventsNearYou')
  bool? get newEventsNearYou;
  @override
  @JsonKey(name: 'eventsBasedOnInterest')
  bool? get eventsBasedOnInterest;
  @override
  @JsonKey(name: 'reminders')
  bool? get reminders;
  @override
  @JsonKey(name: 'offersDiscounts')
  bool? get offersDiscounts;
  @override
  @JsonKey(name: 'appUpdates')
  bool? get appUpdates;

  /// Create a copy of NotificationPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationPreferencesImplCopyWith<_$NotificationPreferencesImpl>
      get copyWith => throw _privateConstructorUsedError;
}
