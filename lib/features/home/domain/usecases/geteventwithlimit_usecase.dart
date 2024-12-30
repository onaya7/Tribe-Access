import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/home/domain/repositories/home_repository.dart';

class GetEventWithLimitParams extends Equatable {
  const GetEventWithLimitParams({
    required this.page,
    required this.limit,
  });
  final String page;
  final String limit;

  @override
  List<Object> get props => [page, limit];
}

@lazySingleton
class GetEventWithLimitUsecase extends UseCase<EventModel, GetEventWithLimitParams> {
  GetEventWithLimitUsecase({
    required this.repository,
  });
  final HomeRepository repository;

  @override
  Future<Either<Failure, EventModel>> call(GetEventWithLimitParams params) {
    return repository.getEventWithLimit(
      page: params.page,
      limit: params.limit,
    );
  }
}
