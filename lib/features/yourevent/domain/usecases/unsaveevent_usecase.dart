import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/yourevent/domain/repositories/yourevent_repository.dart';

class UnSaveEventParams extends Equatable {
  const UnSaveEventParams({
    required this.eventId,
  });
  final String eventId;

  @override
  List<Object> get props => [eventId];
}

@lazySingleton
class UnSaveEventUsecase extends UseCase<bool, UnSaveEventParams> {
  UnSaveEventUsecase({
    required this.repository,
  });
  final YourEventRepository repository;

  @override
  Future<Either<Failure, bool>> call(UnSaveEventParams params) {
    return repository.unsaveEvent(
      eventId: params.eventId,
    );
  }
}
