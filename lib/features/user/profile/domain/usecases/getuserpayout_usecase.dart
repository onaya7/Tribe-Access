import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/profile/data/models/payout_model.dart';
import 'package:tribe/features/user/profile/domain/repositories/profile_repository.dart';

@lazySingleton
class GetUserPayoutUsecase extends UseCase<List<Payoutmodel>, NoParams> {
  GetUserPayoutUsecase({required this.repository});
  final ProfileRepository repository;

  @override
  Future<Either<Failure, List<Payoutmodel>>> call(NoParams params) {
    return repository.getUserPayouts();
  }
}
