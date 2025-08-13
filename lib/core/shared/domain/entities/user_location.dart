import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_location.freezed.dart';

@freezed
abstract class UserLocation with _$UserLocation {
  const factory UserLocation({
    required double latitude,
    required double longitude,
    required String address,
    String? city,
    String? country,
  }) = _UserLocation;

  factory UserLocation.empty() =>
      const UserLocation(latitude: 0, longitude: 0, address: '');
}
