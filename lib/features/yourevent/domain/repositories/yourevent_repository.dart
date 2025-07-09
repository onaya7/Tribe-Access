import 'package:dartz/dartz.dart';
import 'package:tribe/core/constants/enums.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/yourevent/data/models/orderdetails_model.dart';
import 'package:tribe/features/yourevent/data/models/ordersummary_model.dart';
import 'package:tribe/features/yourevent/data/models/paidticket_model.dart';
import 'package:tribe/features/yourevent/data/models/payment_model.dart';
import 'package:tribe/features/yourevent/data/models/userevent_model.dart';

// ignore: one_member_abstracts
abstract class YourEventRepository {
  Future<Either<Failure, List<UserEventModel>>> getUserEvent({
    required String status,
  });

  Future<Either<Failure, UserEventModel>> getEventDetails({
    required String eventId,
  });

  Future<Either<Failure, bool>> saveEvent({
    required String eventId,
  });

  Future<Either<Failure, bool>> unsaveEvent({
    required String eventId,
  });

  Future<Either<Failure, OrderSummaryModel>> getOrderSummary({
    required String eventId,
  });
  Future<Either<Failure, OrderSummaryModel>> updateOrderSummary({
    required String eventId,
    required Map<String, int> ticketQuantities,
  });

  Future<Either<Failure, PaymentModel>> purchaseTicket({
    required Map<String, int> ticketQuantities,
    required PaymentType type,
  });

  Future<Either<Failure, OrderDetails>> getOrderDetails({
    required String paymentId,
  });

  Future<Either<Failure, List<PaidTicket>>> getUserTickets();
}
