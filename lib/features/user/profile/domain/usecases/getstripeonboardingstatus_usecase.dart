import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/profile/domain/repositories/profile_repository.dart';

@lazySingleton
class GetStripeOnboardingStatusUsecase extends UseCase<bool, NoParams> {
  GetStripeOnboardingStatusUsecase({required this.repository});
  final ProfileRepository repository;

  @override
  Future<Either<Failure, bool>> call(NoParams params) {
    return repository.getStripeOnboardingStatus();
  }
}
