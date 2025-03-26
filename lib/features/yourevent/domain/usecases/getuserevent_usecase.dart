import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/yourevent/data/models/userevent_model.dart';
import 'package:tribe/features/yourevent/domain/repositories/yourevent_repository.dart';

class GetUserEventParams extends Equatable {
  const GetUserEventParams({
    required this.status,
  });
  final String status;

  @override
  List<Object> get props => [status];
}

@lazySingleton
class GetUserEventUsecase extends UseCase<List<UserEventModel>, GetUserEventParams> {
  GetUserEventUsecase({
    required this.repository,
  });
  final YourEventRepository repository;

  @override
  Future<Either<Failure, List<UserEventModel>>> call(GetUserEventParams params) {
    return repository.getUserEvent(
      status: params.status,
    );
  }
}
