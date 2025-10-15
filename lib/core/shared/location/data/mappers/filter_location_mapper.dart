import 'package:tribe/core/shared/location/data/models/filter_location_model.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';

abstract class FilterLocationMapper {
  static FilterLocationModel toModel(FilterLocation entity) {
    return FilterLocationModel(
      name: entity.name,
      coordinates: entity.coordinates,
      type: entity.type,
    );
  }

  static FilterLocation toEntity(FilterLocationModel model) {
    return FilterLocation(
      name: model.name,
      coordinates: model.coordinates,
      type: model.type,
    );
  }
}
