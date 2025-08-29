import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/yourevent/data/models/paidticket_model.dart';
import 'package:tribe/features/user/yourevent/domain/repositories/yourevent_repository.dart';

@lazySingleton
class GetUserTicketsUsecase extends UseCase<List<PaidTicket>, NoParams> {
  GetUserTicketsUsecase({required this.repository});
  final YourEventRepository repository;

  @override
  Future<Either<Failure, List<PaidTicket>>> call(NoParams params) {
    return repository.getUserTickets();
  }
}
