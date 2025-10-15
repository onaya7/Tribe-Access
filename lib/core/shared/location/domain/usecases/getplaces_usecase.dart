import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/data/models/places_model.dart';
import 'package:tribe/core/shared/location/domain/repositories/location_repository.dart';
import 'package:tribe/core/usecase/usecase.dart';

class GetPlacesParams extends Equatable {
  const GetPlacesParams({required this.query});
  final String query;

  @override
  List<Object> get props => [query];
}

@lazySingleton
final class GetPlacesUsecase extends UseCase<List<PlacesModel>, GetPlacesParams> {
  GetPlacesUsecase({required this.repository});
  final LocationRepository repository;

  @override
  Future<Either<Failure, List<PlacesModel>>> call(GetPlacesParams params) {
    return repository.getPlaces(params.query);
  }
}
