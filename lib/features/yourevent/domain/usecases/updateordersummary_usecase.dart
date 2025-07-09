import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/yourevent/data/models/ordersummary_model.dart';
import 'package:tribe/features/yourevent/domain/repositories/yourevent_repository.dart';

class UpdateOrderSummaryParams extends Equatable {
  const UpdateOrderSummaryParams({
    required this.eventId,
    required this.ticketQuantities,
  });
  final String eventId;
  final Map<String, int> ticketQuantities;
  @override
  List<Object> get props => [eventId, ticketQuantities];
}

@lazySingleton
class UpdateOrderSummaryUsecase extends UseCase<OrderSummaryModel, UpdateOrderSummaryParams> {
  UpdateOrderSummaryUsecase({
    required this.repository,
  });
  final YourEventRepository repository;

  @override
  Future<Either<Failure, OrderSummaryModel>> call(UpdateOrderSummaryParams params) {
    return repository.updateOrderSummary(
      eventId: params.eventId,
      ticketQuantities: params.ticketQuantities,
    );
  }
}
