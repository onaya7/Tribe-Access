import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/constants/enums.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/yourevent/data/models/payment_model.dart';
import 'package:tribe/features/yourevent/domain/repositories/yourevent_repository.dart';

class PurchaseTicketParams extends Equatable {
  const PurchaseTicketParams({
    required this.ticketQuantities,
    required this.type,
  });

  final Map<String, int> ticketQuantities;
  final PaymentType type;
  @override
  List<Object> get props => [ticketQuantities, type];
}

@lazySingleton
class PurchaseTicketUsecase extends UseCase<PaymentModel, PurchaseTicketParams> {
  PurchaseTicketUsecase({
    required this.repository,
  });
  final YourEventRepository repository;

  @override
  Future<Either<Failure, PaymentModel>> call(PurchaseTicketParams params) {
    return repository.purchaseTicket(
      ticketQuantities: params.ticketQuantities,
      type: params.type,
    );
  }
}
