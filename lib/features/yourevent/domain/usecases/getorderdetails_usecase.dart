import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/yourevent/data/models/orderdetails_model.dart';
import 'package:tribe/features/yourevent/domain/repositories/yourevent_repository.dart';

class GetOrderDetailsParams extends Equatable {
  const GetOrderDetailsParams({
    required this.paymentId,
  });
  final String paymentId;

  @override
  List<Object> get props => [paymentId];
}

@lazySingleton
class GetOrderDetailsUsecase extends UseCase<OrderDetails, GetOrderDetailsParams> {
  GetOrderDetailsUsecase({
    required this.repository,
  });
  final YourEventRepository repository;

  @override
  Future<Either<Failure, OrderDetails>> call(GetOrderDetailsParams params) {
    return repository.getOrderDetails(
      paymentId: params.paymentId,
    );
  }
}
