import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/host/createevent/data/models/event_request_model.dart';
import 'package:tribe/features/host/createevent/data/models/event_response_model.dart';
import 'package:tribe/features/host/createevent/domain/repositories/createevent_repository.dart';

class CreateEventParams extends Equatable {
  const CreateEventParams({required this.body});
  final EventRequestModel body;

  @override
  List<Object> get props => [body];
}

@lazySingleton
class CreateEventUsecase extends UseCase<EventResponseModel, CreateEventParams> {
  CreateEventUsecase({required this.repository});
  final CreateEventRepository repository;

  @override
  Future<Either<Failure, EventResponseModel>> call(CreateEventParams params) {
    return repository.createEvent(body: params.body);
  }
}
