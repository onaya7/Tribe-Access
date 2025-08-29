import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/yourevent/data/models/scanticket_model.dart';
import 'package:tribe/features/user/yourevent/domain/repositories/yourevent_repository.dart';

class ScanTicketParams extends Equatable {
  const ScanTicketParams({required this.id});
  final String id;

  @override
  List<Object> get props => [id];
}

@lazySingleton
class ScanTicketUsecase extends UseCase<ScanTicketModel, ScanTicketParams> {
  ScanTicketUsecase({required this.repository});
  final YourEventRepository repository;

  @override
  Future<Either<Failure, ScanTicketModel>> call(ScanTicketParams params) {
    return repository.scanTicket(id: params.id);
  }
}
