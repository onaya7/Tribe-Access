import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/host/yourevent/data/models/hyourevent_model.dart';
import 'package:tribe/features/host/yourevent/domain/repositories/hyourevent_repository.dart';

class GetYourEventParams extends Equatable {
  const GetYourEventParams({required this.page, required this.limit, required this.status});

  final int page;
  final int limit;
  final String status;

  @override
  List<Object> get props => [page, limit, status];
}

@lazySingleton
class GetYourEventUsecase extends UseCase<HYourEventModel, GetYourEventParams> {
  GetYourEventUsecase({required this.repository});
  final HYourEventRepository repository;

  @override
  Future<Either<Failure, HYourEventModel>> call(GetYourEventParams params) {
    return repository.getYourEvent(page: params.page, limit: params.limit, status: params.status);
  }
}
