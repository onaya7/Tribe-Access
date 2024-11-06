// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthModelImpl _$$AuthModelImplFromJson(Map<String, dynamic> json) =>
    _$AuthModelImpl(
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      userPreference: json['userPreference'] == null
          ? null
          : UserPreference.fromJson(
              json['userPreference'] as Map<String, dynamic>),
      authToken: json['authToken'] as String?,
    );

Map<String, dynamic> _$$AuthModelImplToJson(_$AuthModelImpl instance) =>
    <String, dynamic>{
      'user': instance.user,
      'userPreference': instance.userPreference,
      'authToken': instance.authToken,
    };

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      id: json['_id'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      googleId: json['googleId'] as String?,
      picture: json['picture'] as String?,
      emailVerified: json['emailVerified'] as bool?,
      phoneVerified: json['phoneVerified'] as bool?,
      roles:
          (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList(),
      mfaEnabled: json['mfaEnabled'] as bool?,
      interests: json['interests'] as List<dynamic>?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      v: (json['__v'] as num?)?.toInt(),
      phone: json['phone'] as String?,
      bio: json['bio'] as String?,
      dateOfBirth: json['dateOfBirth'] == null
          ? null
          : DateTime.parse(json['dateOfBirth'] as String),
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'googleId': instance.googleId,
      'picture': instance.picture,
      'emailVerified': instance.emailVerified,
      'phoneVerified': instance.phoneVerified,
      'roles': instance.roles,
      'mfaEnabled': instance.mfaEnabled,
      'interests': instance.interests,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      '__v': instance.v,
      'phone': instance.phone,
      'bio': instance.bio,
      'dateOfBirth': instance.dateOfBirth?.toIso8601String(),
    };

_$UserPreferenceModelImpl _$$UserPreferenceModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UserPreferenceModelImpl(
      userPreference: json['userPreference'] == null
          ? null
          : UserPreference.fromJson(
              json['userPreference'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$UserPreferenceModelImplToJson(
        _$UserPreferenceModelImpl instance) =>
    <String, dynamic>{
      'userPreference': instance.userPreference,
    };

_$UserPreferenceImpl _$$UserPreferenceImplFromJson(Map<String, dynamic> json) =>
    _$UserPreferenceImpl(
      notificationPreferences: json['notificationPreferences'] == null
          ? null
          : NotificationPreferences.fromJson(
              json['notificationPreferences'] as Map<String, dynamic>),
      id: json['_id'] as String?,
      userId: json['userId'] as String?,
      languagePreference: json['languagePreference'] as String?,
      sharePrivateData: json['sharePrivateData'] as bool?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      v: (json['__v'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UserPreferenceImplToJson(
        _$UserPreferenceImpl instance) =>
    <String, dynamic>{
      'notificationPreferences': instance.notificationPreferences,
      '_id': instance.id,
      'userId': instance.userId,
      'languagePreference': instance.languagePreference,
      'sharePrivateData': instance.sharePrivateData,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      '__v': instance.v,
    };

_$NotificationPreferencesImpl _$$NotificationPreferencesImplFromJson(
        Map<String, dynamic> json) =>
    _$NotificationPreferencesImpl(
      newEventsNearYou: json['newEventsNearYou'] as bool?,
      eventsBasedOnInterest: json['eventsBasedOnInterest'] as bool?,
      reminders: json['reminders'] as bool?,
      offersDiscounts: json['offersDiscounts'] as bool?,
      appUpdates: json['appUpdates'] as bool?,
    );

Map<String, dynamic> _$$NotificationPreferencesImplToJson(
        _$NotificationPreferencesImpl instance) =>
    <String, dynamic>{
      'newEventsNearYou': instance.newEventsNearYou,
      'eventsBasedOnInterest': instance.eventsBasedOnInterest,
      'reminders': instance.reminders,
      'offersDiscounts': instance.offersDiscounts,
      'appUpdates': instance.appUpdates,
    };
