import 'package:tribe/core/shared/location/data/models/user_location_model.dart';
import 'package:tribe/core/shared/location/domain/entities/user_location.dart';

abstract class UserLocationMappers {
  static UserLocation toEntity(UserLocationModel model) => UserLocation(
    latitude: model.latitude,
    longitude: model.longitude,
    city: model.city,
    address: model.address ?? '',
  );

  static List<UserLocation> getEntities(List<UserLocationModel> models) =>
      models.map(toEntity).toList();
}
