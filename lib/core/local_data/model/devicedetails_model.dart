import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

part 'devicedetails_model.freezed.dart';
part 'devicedetails_model.g.dart';

@freezed
@HiveType(typeId: 0)
abstract class DeviceDetailsModel with _$DeviceDetailsModel {
  const factory DeviceDetailsModel({
    @HiveField(0) String? osVersion,
    @HiveField(1) String? deviceName,
    @HiveField(2) String? deviceType,
    @HiveField(3) String? versionCode,
    @HiveField(4) String? notificationToken,
    @HiveField(5) String? phoneId,
    @HiveField(6) String? buildNumber,
    @HiveField(7) String? deviceToken,
  }) = _DeviceDetailsModel;
}
