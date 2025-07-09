import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/yourevent/data/models/ordersummary_model.dart';
import 'package:tribe/features/yourevent/domain/repositories/yourevent_repository.dart';

class GetOrderSummaryParams extends Equatable {
  const GetOrderSummaryParams({
    required this.eventId,
  });
  final String eventId;

  @override
  List<Object> get props => [eventId];
}

@lazySingleton
class GetOrderSummaryUsecase extends UseCase<OrderSummaryModel, GetOrderSummaryParams> {
  GetOrderSummaryUsecase({
    required this.repository,
  });
  final YourEventRepository repository;

  @override
  Future<Either<Failure, OrderSummaryModel>> call(GetOrderSummaryParams params) {
    return repository.getOrderSummary(
      eventId: params.eventId,
    );
  }
}
