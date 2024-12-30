import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/home/domain/repositories/home_repository.dart';

class GetEventWithTagParams extends Equatable {
  const GetEventWithTagParams({
    required this.tag,
  });
  final String tag;

  @override
  List<Object> get props => [tag];
}

@lazySingleton
class GetEventWithTagUsecase extends UseCase<EventModel, GetEventWithTagParams> {
  GetEventWithTagUsecase({
    required this.repository,
  });
  final HomeRepository repository;

  @override
  Future<Either<Failure, EventModel>> call(GetEventWithTagParams params) {
    return repository.getEventWithTag(
      tag: params.tag,
    );
  }
}
