import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/domain/entities/user_location.dart';
import 'package:tribe/core/shared/location/domain/repositories/location_repository.dart';
import 'package:tribe/core/usecase/usecase.dart';

@lazySingleton
class GetCurrentLocationUsecase extends UseCase<UserLocation, NoParams> {
  GetCurrentLocationUsecase(this.repository);
  final LocationRepository repository;

  @override
  Future<Either<Failure, UserLocation>> call(NoParams params) {
    return repository.getCurrentLocation();
  }
}
