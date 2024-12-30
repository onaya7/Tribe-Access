import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/home/domain/repositories/home_repository.dart';

class GetEventWithDatesParams extends Equatable {
  const GetEventWithDatesParams({
    required this.startDate,
    required this.endDate,
  });
  final DateTime startDate;
  final DateTime endDate;

  @override
  List<Object> get props => [startDate, endDate];
}

@lazySingleton
class GetEventWithDatesUsecase extends UseCase<EventModel, GetEventWithDatesParams> {
  GetEventWithDatesUsecase({
    required this.repository,
  });
  final HomeRepository repository;

  @override
  Future<Either<Failure, EventModel>> call(GetEventWithDatesParams params) {
    return repository.getEventWithDates(
      startDate: params.startDate,
      endDate: params.endDate,
    );
  }
}
