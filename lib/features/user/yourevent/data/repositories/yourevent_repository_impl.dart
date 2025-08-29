import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/constants/enums.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/user/yourevent/data/datasources/yourevent_remote_datasource.dart';
import 'package:tribe/features/user/yourevent/data/models/orderdetails_model.dart';
import 'package:tribe/features/user/yourevent/data/models/ordersummary_model.dart';
import 'package:tribe/features/user/yourevent/data/models/paidticket_model.dart';
import 'package:tribe/features/user/yourevent/data/models/payment_model.dart';
import 'package:tribe/features/user/yourevent/data/models/scanticket_model.dart';
import 'package:tribe/features/user/yourevent/data/models/userevent_model.dart';
import 'package:tribe/features/user/yourevent/domain/repositories/yourevent_repository.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: YourEventRepository)
class YourEventRepositoryImpl implements YourEventRepository {
  const YourEventRepositoryImpl({required this.datasource, required this.localDataStorage});
  final YourEventRemoteDatasource datasource;
  final LocalDataStorage localDataStorage;

  @override
  Future<Either<Failure, List<UserEventModel>>> getUserEvent({required String status}) {
    return EitherSafeRunner()<List<UserEventModel>>(
      safeCallback: () async {
        final result = await datasource.getUserEvent(status: status);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, UserEventModel>> getEventDetails({required String eventId}) {
    return EitherSafeRunner()<UserEventModel>(
      safeCallback: () async {
        final result = await datasource.getEventDetails(eventId: eventId);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> saveEvent({required String eventId}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.saveEvent(eventId: eventId);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> unsaveEvent({required String eventId}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.unsaveEvent(eventId: eventId);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, OrderSummaryModel>> getOrderSummary({required String eventId}) {
    return EitherSafeRunner()<OrderSummaryModel>(
      safeCallback: () async {
        final result = await datasource.getOrderSummary(eventId: eventId);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, OrderSummaryModel>> updateOrderSummary({
    required String eventId,
    required Map<String, int> ticketQuantities,
  }) {
    return EitherSafeRunner()<OrderSummaryModel>(
      safeCallback: () async {
        final result = await datasource.updateOrderSummary(eventId: eventId, ticketQuantities: ticketQuantities);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, PaymentModel>> purchaseTicket({
    required PaymentType type,
    String? eventId,
    Map<String, int>? ticketQuantities,
  }) {
    return EitherSafeRunner()<PaymentModel>(
      safeCallback: () async {
        final result = await datasource.purchaseTicket(
          eventId: eventId,
          ticketQuantities: ticketQuantities,
          type: type,
        );
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, OrderDetails>> getOrderDetails({required String paymentId}) {
    return EitherSafeRunner()<OrderDetails>(
      safeCallback: () async {
        final result = await datasource.getOrderDetails(paymentId: paymentId);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, List<PaidTicket>>> getUserTickets() {
    return EitherSafeRunner()<List<PaidTicket>>(
      safeCallback: () async {
        final result = await datasource.getUserTickets();
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, ScanTicketModel>> scanTicket({required String id}) {
    return EitherSafeRunner()<ScanTicketModel>(
      safeCallback: () async {
        final result = await datasource.scanTicket(id: id);
        return result;
      },
    );
  }
}
