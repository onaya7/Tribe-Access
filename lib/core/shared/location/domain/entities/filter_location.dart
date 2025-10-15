import 'package:freezed_annotation/freezed_annotation.dart';

part 'filter_location.freezed.dart';

@freezed
abstract class FilterLocation with _$FilterLocation {
  const factory FilterLocation({
    //Unique
    required LocationFilterType type,
    String? name,
    List<double>? coordinates,
  }) = _FilterLocation;
}

enum LocationFilterType {
  coordinates,
  string;

  String get value {
    switch (this) {
      case LocationFilterType.coordinates:
        return 'coordinates';
      case LocationFilterType.string:
        return 'string';
    }
  }
}
