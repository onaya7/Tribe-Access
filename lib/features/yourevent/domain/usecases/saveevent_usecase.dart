import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/yourevent/domain/repositories/yourevent_repository.dart';

class SaveEventParams extends Equatable {
  const SaveEventParams({
    required this.eventId,
  });
  final String eventId;

  @override
  List<Object> get props => [eventId];
}

@lazySingleton
class SaveEventUsecase extends UseCase<bool, SaveEventParams> {
  SaveEventUsecase({
    required this.repository,
  });
  final YourEventRepository repository;

  @override
  Future<Either<Failure, bool>> call(SaveEventParams params) {
    return repository.saveEvent(
      eventId: params.eventId,
    );
  }
}
