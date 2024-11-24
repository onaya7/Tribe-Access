import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
@HiveType(typeId: 1)
class UserModel with _$UserModel {
  const factory UserModel({
    @HiveField(0) String? id,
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
    @HiveField(21) @Default(true) bool? useSystemlanguage,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
}
