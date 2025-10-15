import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/domain/entities/user_location.dart';
import 'package:tribe/core/shared/location/domain/repositories/location_repository.dart';
import 'package:tribe/core/usecase/usecase.dart';

// class GetCitiesForCountryParams extends Equatable {
//   const GetCitiesForCountryParams({required this.country});

//   final String country;

//   @override
//   List<Object?> get props => [country];
// }

@lazySingleton
class GetCitiesForCountryUsecase extends UseCase<List<UserLocation>, NoParams> {
  GetCitiesForCountryUsecase({required this.repo});

  final LocationRepository repo;
  @override
  Future<Either<Failure, List<UserLocation>>> call(NoParams params) {
    return repo.getCitiesForCountry();
  }
}
