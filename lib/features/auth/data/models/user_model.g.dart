// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserModelAdapter extends TypeAdapter<UserModel> {
  @override
  final int typeId = 1;

  @override
  UserModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return UserModel(
      id: fields[0] as String?,
      name: fields[1] as String?,
      email: fields[2] as String?,
      googleId: fields[3] as String?,
      picture: fields[4] as String?,
      emailVerified: fields[5] as bool?,
      phoneVerified: fields[6] as bool?,
      roles: (fields[7] as List?)?.cast<String>(),
      mfaEnabled: fields[8] as bool?,
      interests: (fields[9] as List?)?.cast<dynamic>(),
      phone: fields[10] as String?,
      bio: fields[11] as String?,
      dateOfBirth: fields[12] as DateTime?,
      newEventsNearYou: fields[13] as bool?,
      eventsBasedOnInterest: fields[14] as bool?,
      reminders: fields[15] as bool?,
      offersDiscounts: fields[16] as bool?,
      appUpdates: fields[17] as bool?,
      userId: fields[18] as String?,
      languagePreference: fields[19] as String?,
      sharePrivateData: fields[20] as bool?,
      useSystemlanguage: fields[21] as bool?,
    );
  }

  @override
  void write(BinaryWriter writer, UserModel obj) {
    writer
      ..writeByte(22)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.googleId)
      ..writeByte(4)
      ..write(obj.picture)
      ..writeByte(5)
      ..write(obj.emailVerified)
      ..writeByte(6)
      ..write(obj.phoneVerified)
      ..writeByte(7)
      ..write(obj.roles)
      ..writeByte(8)
      ..write(obj.mfaEnabled)
      ..writeByte(9)
      ..write(obj.interests)
      ..writeByte(10)
      ..write(obj.phone)
      ..writeByte(11)
      ..write(obj.bio)
      ..writeByte(12)
      ..write(obj.dateOfBirth)
      ..writeByte(13)
      ..write(obj.newEventsNearYou)
      ..writeByte(14)
      ..write(obj.eventsBasedOnInterest)
      ..writeByte(15)
      ..write(obj.reminders)
      ..writeByte(16)
      ..write(obj.offersDiscounts)
      ..writeByte(17)
      ..write(obj.appUpdates)
      ..writeByte(18)
      ..write(obj.userId)
      ..writeByte(19)
      ..write(obj.languagePreference)
      ..writeByte(20)
      ..write(obj.sharePrivateData)
      ..writeByte(21)
      ..write(obj.useSystemlanguage);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: json['id'] as String?,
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
      phone: json['phone'] as String?,
      bio: json['bio'] as String?,
      dateOfBirth: json['dateOfBirth'] == null
          ? null
          : DateTime.parse(json['dateOfBirth'] as String),
      newEventsNearYou: json['newEventsNearYou'] as bool?,
      eventsBasedOnInterest: json['eventsBasedOnInterest'] as bool?,
      reminders: json['reminders'] as bool?,
      offersDiscounts: json['offersDiscounts'] as bool?,
      appUpdates: json['appUpdates'] as bool?,
      userId: json['userId'] as String?,
      languagePreference: json['languagePreference'] as String?,
      sharePrivateData: json['sharePrivateData'] as bool?,
      useSystemlanguage: json['useSystemlanguage'] as bool?,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'googleId': instance.googleId,
      'picture': instance.picture,
      'emailVerified': instance.emailVerified,
      'phoneVerified': instance.phoneVerified,
      'roles': instance.roles,
      'mfaEnabled': instance.mfaEnabled,
      'interests': instance.interests,
      'phone': instance.phone,
      'bio': instance.bio,
      'dateOfBirth': instance.dateOfBirth?.toIso8601String(),
      'newEventsNearYou': instance.newEventsNearYou,
      'eventsBasedOnInterest': instance.eventsBasedOnInterest,
      'reminders': instance.reminders,
      'offersDiscounts': instance.offersDiscounts,
      'appUpdates': instance.appUpdates,
      'userId': instance.userId,
      'languagePreference': instance.languagePreference,
      'sharePrivateData': instance.sharePrivateData,
      'useSystemlanguage': instance.useSystemlanguage,
    };
