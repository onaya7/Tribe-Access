import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
import 'package:tribe/features/user/radar/domain/repositories/radar_repository.dart';

class GetEventWithCoordinateParams extends Equatable {
  const GetEventWithCoordinateParams({required this.longitude, required this.latitude, required this.radius});
  final String longitude;
  final String latitude;
  final String radius;

  @override
  List<Object> get props => [longitude, latitude, radius];
}

@lazySingleton
class GetEventWithCoordinateUsecase extends UseCase<EventModel, GetEventWithCoordinateParams> {
  GetEventWithCoordinateUsecase({required this.repository});
  final RadarRepository repository;

  @override
  Future<Either<Failure, EventModel>> call(GetEventWithCoordinateParams params) {
    return repository.getEventWithCoordinate(
      longitude: params.longitude,
      latitude: params.latitude,
      radius: params.radius,
    );
  }
}
