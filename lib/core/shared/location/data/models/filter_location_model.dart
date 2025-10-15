import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';

part 'filter_location_model.freezed.dart';
part 'filter_location_model.g.dart';

@freezed
abstract class FilterLocationModel with _$FilterLocationModel {
  const factory FilterLocationModel({
    required LocationFilterType type,
    String? name,
    List<double>? coordinates,
  }) = _FilterLocationModel;

  factory FilterLocationModel.fromJson(Map<String, dynamic> json) =>
      _$FilterLocationModelFromJson(json);
}
