import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/domain/entities/user_location.dart';
import 'package:tribe/core/shared/location/domain/repositories/location_repository.dart';
import 'package:tribe/core/usecase/usecase.dart';

class CustomLocationSearchParams extends Equatable {
  const CustomLocationSearchParams({required this.query});
  final String query;

  @override
  List<Object> get props => [query];
}

@lazySingleton
final class CustomLocationSearchUsecase
    extends UseCase<List<UserLocation>, CustomLocationSearchParams> {
  CustomLocationSearchUsecase({required this.repository});
  final LocationRepository repository;

  @override
  Future<Either<Failure, List<UserLocation>>> call(
    CustomLocationSearchParams params,
  ) {
    return repository.customSearch(params.query);
  }
}
