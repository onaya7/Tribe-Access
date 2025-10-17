import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/profile/domain/repositories/profile_repository.dart';

@lazySingleton
class ConnectToStripeUsecase extends UseCase<String, NoParams> {
  ConnectToStripeUsecase({required this.repository});
  final ProfileRepository repository;

  @override
  Future<Either<Failure, String>> call(NoParams params) {
    return repository.connectToStripe();
  }
}
