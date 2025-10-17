import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/host/createevent/data/models/cticket_request_model.dart';
import 'package:tribe/features/host/createevent/domain/repositories/createevent_repository.dart';

class CreateTicketParams extends Equatable {
  const CreateTicketParams({required this.body});
  final CTicketRequestModel body;

  @override
  List<Object> get props => [body];
}

@lazySingleton
class CreateTicketUsecase extends UseCase<bool, CreateTicketParams> {
  CreateTicketUsecase({required this.repository});
  final CreateEventRepository repository;

  @override
  Future<Either<Failure, bool>> call(CreateTicketParams params) {
    return repository.createTicket(body: params.body);
  }
}
