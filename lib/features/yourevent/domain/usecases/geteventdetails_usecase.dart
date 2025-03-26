import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/yourevent/data/models/userevent_model.dart';
import 'package:tribe/features/yourevent/domain/repositories/yourevent_repository.dart';

class GetEventDetailsParams extends Equatable {
  const GetEventDetailsParams({
    required this.eventId,
  });
  final String eventId;

  @override
  List<Object> get props => [eventId];
}

@lazySingleton
class GetEventDetailsUsecase extends UseCase<UserEventModel, GetEventDetailsParams> {
  GetEventDetailsUsecase({
    required this.repository,
  });
  final YourEventRepository repository;

  @override
  Future<Either<Failure, UserEventModel>> call(GetEventDetailsParams params) {
    return repository.getEventDetails(
      eventId: params.eventId,
    );
  }
}
