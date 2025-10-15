import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/host/createevent/domain/repositories/createevent_repository.dart';

class PublishEventParams extends Equatable {
  const PublishEventParams({required this.eventId});
  final String eventId;

  @override
  List<Object> get props => [eventId];
}

@lazySingleton
class PublishEventUsecase extends UseCase<bool, PublishEventParams> {
  PublishEventUsecase({required this.repository});
  final CreateEventRepository repository;

  @override
  Future<Either<Failure, bool>> call(PublishEventParams params) {
    return repository.publishEvent(eventId: params.eventId);
  }
}
