import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_model.freezed.dart';
part 'auth_model.g.dart';

@freezed
abstract class AuthModel with _$AuthModel {
  const factory AuthModel({
    @JsonKey(name: 'user') User? user,
    @JsonKey(name: 'userPreference') UserPreference? userPreference,
    @JsonKey(name: 'authToken') String? authToken,
  }) = _AuthModel;

  factory AuthModel.fromJson(Map<String, dynamic> json) => _$AuthModelFromJson(json);
}

@freezed
abstract class User with _$User {
  const factory User({
    @JsonKey(name: '_id') String? id,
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
    @JsonKey(name: 'dateOfBirth') DateTime? dateOfBirth,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
abstract class UserPreferenceModel with _$UserPreferenceModel {
  const factory UserPreferenceModel({@JsonKey(name: 'userPreference') UserPreference? userPreference}) =
      _UserPreferenceModel;

  factory UserPreferenceModel.fromJson(Map<String, dynamic> json) => _$UserPreferenceModelFromJson(json);
}

@freezed
abstract class UserPreference with _$UserPreference {
  const factory UserPreference({
    @JsonKey(name: 'notificationPreferences') NotificationPreferences? notificationPreferences,
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'userId') String? userId,
    @JsonKey(name: 'languagePreference') String? languagePreference,
    @JsonKey(name: 'sharePrivateData') bool? sharePrivateData,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
  }) = _UserPreference;

  factory UserPreference.fromJson(Map<String, dynamic> json) => _$UserPreferenceFromJson(json);
}

@freezed
abstract class NotificationPreferences with _$NotificationPreferences {
  const factory NotificationPreferences({
    @JsonKey(name: 'newEventsNearYou') bool? newEventsNearYou,
    @JsonKey(name: 'eventsBasedOnInterest') bool? eventsBasedOnInterest,
    @JsonKey(name: 'reminders') bool? reminders,
    @JsonKey(name: 'offersDiscounts') bool? offersDiscounts,
    @JsonKey(name: 'appUpdates') bool? appUpdates,
  }) = _NotificationPreferences;

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) => _$NotificationPreferencesFromJson(json);
}
