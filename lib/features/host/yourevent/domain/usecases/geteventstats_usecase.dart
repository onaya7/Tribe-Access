import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/host/home/data/models/eventstats_model.dart';
import 'package:tribe/features/host/yourevent/domain/repositories/hyourevent_repository.dart';

class GetEventStatsParams extends Equatable {
  const GetEventStatsParams({required this.eventId});
  final String eventId;

  @override
  List<Object> get props => [eventId];
}

@lazySingleton
class GetEventStatsUsecase extends UseCase<EventStatModel, GetEventStatsParams> {
  GetEventStatsUsecase({required this.repository});
  final HYourEventRepository repository;

  @override
  Future<Either<Failure, EventStatModel>> call(GetEventStatsParams params) {
    return repository.getEventStats(eventId: params.eventId);
  }
}
