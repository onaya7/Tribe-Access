import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/data/models/placesdetails_model.dart';
import 'package:tribe/core/shared/location/domain/repositories/location_repository.dart';
import 'package:tribe/core/usecase/usecase.dart';

class GetPlaceDetailsParams extends Equatable {
  const GetPlaceDetailsParams({required this.placeId});
  final String placeId;

  @override
  List<Object> get props => [placeId];
}

@lazySingleton
final class GetPlaceDetailsUsecase extends UseCase<PlaceDetails, GetPlaceDetailsParams> {
  GetPlaceDetailsUsecase({required this.repository});
  final LocationRepository repository;

  @override
  Future<Either<Failure, PlaceDetails>> call(GetPlaceDetailsParams params) {
    return repository.getPlaceDetails(params.placeId);
  }
}
