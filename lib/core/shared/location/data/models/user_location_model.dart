import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_location_model.freezed.dart';
part 'user_location_model.g.dart';

@freezed
abstract class UserLocationModel with _$UserLocationModel {
  const factory UserLocationModel({
    required double latitude,
    required double longitude,
    String? address,
    String? city,
    String? country,
  }) = _UserLocationModel;

  factory UserLocationModel.fromJson(Map<String, dynamic> json) =>
      _$UserLocationModelFromJson(json);
}
