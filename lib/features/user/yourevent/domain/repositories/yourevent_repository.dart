import 'package:dartz/dartz.dart';
import 'package:tribe/core/constants/enums.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/user/yourevent/data/models/orderdetails_model.dart';
import 'package:tribe/features/user/yourevent/data/models/ordersummary_model.dart';
import 'package:tribe/features/user/yourevent/data/models/paidticket_model.dart';
import 'package:tribe/features/user/yourevent/data/models/payment_model.dart';
import 'package:tribe/features/user/yourevent/data/models/scanticket_model.dart';
import 'package:tribe/features/user/yourevent/data/models/userevent_model.dart';

abstract class YourEventRepository {
  Future<Either<Failure, List<UserEventModel>>> getUserEvent({required String status});

  Future<Either<Failure, UserEventModel>> getEventDetails({required String eventId});

  Future<Either<Failure, bool>> saveEvent({required String eventId});

  Future<Either<Failure, bool>> unsaveEvent({required String eventId});

  Future<Either<Failure, OrderSummaryModel>> getOrderSummary({required String eventId});
  Future<Either<Failure, OrderSummaryModel>> updateOrderSummary({
    required String eventId,
    required Map<String, int> ticketQuantities,
  });

  Future<Either<Failure, PaymentModel>> purchaseTicket({
    required PaymentType type,
    String? eventId,
    Map<String, int>? ticketQuantities,
  });

  Future<Either<Failure, OrderDetails>> getOrderDetails({required String paymentId});

  Future<Either<Failure, List<PaidTicket>>> getUserTickets();

  Future<Either<Failure, ScanTicketModel>> scanTicket({required String id});
}
