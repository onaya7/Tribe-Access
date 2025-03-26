import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/home/domain/repositories/home_repository.dart';

class GetEventWithSearchParams extends Equatable {
  const GetEventWithSearchParams({
    required this.search,
    required this.page,
    required this.limit,
  });
  final String search;
  final String page;
  final String limit;

  @override
  List<Object> get props => [search];
}

@lazySingleton
class GetEventWithSearchUsecase extends UseCase<EventModel, GetEventWithSearchParams> {
  GetEventWithSearchUsecase({
    required this.repository,
  });
  final HomeRepository repository;

  @override
  Future<Either<Failure, EventModel>> call(GetEventWithSearchParams params) {
    return repository.getEventWithSearch(
      search: params.search,
      page: params.page,
      limit: params.limit,
    );
  }
}
