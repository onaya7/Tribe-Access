import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/host/createevent/data/models/event_request_model.dart';
import 'package:tribe/features/host/createevent/data/models/event_response_model.dart';
import 'package:tribe/features/host/createevent/domain/repositories/createevent_repository.dart';

class EditEventParams extends Equatable {
  const EditEventParams({required this.eventId, required this.body});
  final String eventId;
  final EventRequestModel body;

  @override
  List<Object> get props => [eventId, body];
}

@lazySingleton
class EditEventUsecase extends UseCase<EventResponseModel, EditEventParams> {
  EditEventUsecase({required this.repository});
  final CreateEventRepository repository;

  @override
  Future<Either<Failure, EventResponseModel>> call(EditEventParams params) {
    return repository.editEvent(eventId: params.eventId, body: params.body);
  }
}
