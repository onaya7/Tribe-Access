import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/home/domain/repositories/home_repository.dart';

class GetEventByIdParams extends Equatable {
  const GetEventByIdParams({
    required this.id,
  });
  final String id;

  @override
  List<Object> get props => [id];
}

@lazySingleton
class GetEventByIdUsecase extends UseCase<Event, GetEventByIdParams> {
  GetEventByIdUsecase({
    required this.repository,
  });
  final HomeRepository repository;

  @override
  Future<Either<Failure, Event>> call(GetEventByIdParams params) {
    return repository.getEventById(
      id: params.id,
    );
  }
}
