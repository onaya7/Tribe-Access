import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:tribe/core/constants/app_url.dart';
import 'package:tribe/core/constants/enums.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/network_info/api_client.dart';
import 'package:tribe/core/network_info/network_info.dart';
import 'package:tribe/features/yourevent/data/models/orderdetails_model.dart';
import 'package:tribe/features/yourevent/data/models/ordersummary_model.dart';
import 'package:tribe/features/yourevent/data/models/paidticket_model.dart';
import 'package:tribe/features/yourevent/data/models/payment_model.dart';
import 'package:tribe/features/yourevent/data/models/userevent_model.dart';
import 'package:tribe/utils/internet_safe_runner.dart';
import 'package:tribe/utils/logger.dart';

abstract class YourEventRemoteDatasource {
  Future<List<UserEventModel>> getUserEvent({
    required String status,
  });
  Future<UserEventModel> getEventDetails({
    required String eventId,
  });

  Future<bool> saveEvent({
    required String eventId,
  });

  Future<bool> unsaveEvent({
    required String eventId,
  });
  Future<OrderSummaryModel> getOrderSummary({
    required String eventId,
  });

  Future<OrderSummaryModel> updateOrderSummary({
    required String eventId,
    required Map<String, int> ticketQuantities,
  });

  Future<PaymentModel> purchaseTicket({
    required Map<String, int> ticketQuantities,
    required PaymentType type,
  });

  Future<PaymentModel> payWithApplePay({
    required String clientSecret,
  });

  Future<PaymentModel> payWithCard({
    required String clientSecret,
  });

  Future<OrderDetails> getOrderDetails({
    required String paymentId,
  });

  Future<List<PaidTicket>> getUserTickets();
}

final PrettyDioLogger _prettyDioLogger = PrettyDioLogger(
  requestHeader: true,
  requestBody: true,
);

final RetryInterceptor _retryInterceptor = RetryInterceptor(
  dio: Dio(),
  logPrint: print, // retry count (optional)
  retryDelays: const [
    Duration(seconds: 1), // wait 1 sec before first retry
    Duration(seconds: 2), // wait 2 sec before second retry
    Duration(seconds: 3), // wait 3 sec before third retry
  ],
);

@LazySingleton(as: YourEventRemoteDatasource)
class YourEventRemoteDatasourceImpl implements YourEventRemoteDatasource {
  YourEventRemoteDatasourceImpl({
    required this.networkInfo,
    required this.localDataStorage,
    required this.dio,
  }) : super() {
    dio.interceptors.add(_prettyDioLogger);
    dio.interceptors.add(_retryInterceptor);
    client = ApiClient(
      dio,
      baseUrl: AppUrl.baseUrl,
    );
    internetSafeRunner = InternetSafeRunner(networkInfo);
  }
  final NetworkInfo networkInfo;
  final LocalDataStorage localDataStorage;
  final Dio dio;
  late final ApiClient client;
  late final InternetSafeRunner internetSafeRunner;

  @override
  Future<List<UserEventModel>> getUserEvent({
    required String status,
  }) {
    return internetSafeRunner<List<UserEventModel>>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.getRequest(
            token: 'Bearer $userToken',
            path: AppUrl.getUserEvents,
            query: status == 'past'
                ? {
                    'timeFilter': status,
                  }
                : status == 'all'
                    ? {}
                    : {
                        'action': status,
                      });
        final data = result.response.data['data'] as List;
        return data.map((e) => UserEventModel.fromJson(e as Map<String, dynamic>)).toList();
      },
    );
  }

  @override
  Future<UserEventModel> getEventDetails({
    required String eventId,
  }) {
    return internetSafeRunner<UserEventModel>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result =
            await client.getRequest(token: 'Bearer $userToken', path: '${AppUrl.getEventDetails}/$eventId', query: {});
        final data = result.response.data['data'] as Map<String, dynamic>;
        return UserEventModel.fromJson(data);
      },
    );
  }

  @override
  Future<bool> saveEvent({
    required String eventId,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.saveEvent,
          body: {
            'eventId': eventId,
          },
        );
        return result.response.statusCode == 200;
      },
    );
  }

  @override
  Future<bool> unsaveEvent({
    required String eventId,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.deleteRequest(
          token: 'Bearer $userToken',
          path: '${AppUrl.unsaveEvent}/$eventId',
          query: {},
        );
        return result.response.statusCode == 200;
      },
    );
  }

  @override
  Future<OrderSummaryModel> getOrderSummary({
    required String eventId,
  }) {
    return internetSafeRunner<OrderSummaryModel>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();

        final userToken = await localDataStorage.getAccessToken();
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: '${AppUrl.getOrderSummary}/$eventId',
          body: null,
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return OrderSummaryModel.fromJson(data);
      },
    );
  }

  @override
  Future<OrderSummaryModel> updateOrderSummary({
    required String eventId,
    required Map<String, int> ticketQuantities,
  }) {
    return internetSafeRunner<OrderSummaryModel>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: '${AppUrl.getOrderSummary}/$eventId',
          body: {
            'ticketQuantities': ticketQuantities,
          },
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return OrderSummaryModel.fromJson(data);
      },
    );
  }

  @override
  Future<PaymentModel> purchaseTicket({required Map<String, int> ticketQuantities, required PaymentType type}) {
    return internetSafeRunner<PaymentModel>(
      safeCallback: () async {
        var status = const PaymentModel();
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.purchaseTicket,
          body: {
            'ticketQuantities': ticketQuantities,
          },
        );
        final clientSecret = result.response.data['data']['clientSecret'] as String;
        if (type == PaymentType.applePay) {
          logger.d('Apple Pay Client Secret: $clientSecret');
          status = await payWithApplePay(clientSecret: clientSecret);
        } else if (type == PaymentType.card) {
          logger.d('Card Payment Client Secret: $clientSecret');
          status = await payWithCard(clientSecret: clientSecret);
        }

        return status;
      },
    );
  }

  @override
  Future<PaymentModel> payWithApplePay({
    required String clientSecret,
  }) {
    return internetSafeRunner<PaymentModel>(
      safeCallback: () async {
        var result = const PaymentModel();

        try {
          // Check if Apple Pay is available
          final isApplePaySupported = await Stripe.instance.isPlatformPaySupported();
          if (!isApplePaySupported) {
            throw Exception('Apple Pay is not supported on this device');
          }

          // Initialize Payment Sheet
          await Stripe.instance.initPaymentSheet(
            paymentSheetParameters: SetupPaymentSheetParameters(
              paymentIntentClientSecret: clientSecret,
              merchantDisplayName: 'Tribe',
              applePay: const PaymentSheetApplePay(
                merchantCountryCode: 'US',
              ),
              googlePay: null,
            ),
          );
          logger.d('Payment Sheet Initialized with client secret: $clientSecret');

          // Present the Payment Sheet
          await Stripe.instance.presentPaymentSheet();
          logger.d('Payment Sheet Presented and Payment Completed');

          // Retrieve the payment intent to get the payment ID
          final paymentIntent = await Stripe.instance.retrievePaymentIntent(clientSecret);
          logger.d('Payment Intent ID: ${paymentIntent.id}');

          // If we reach here, payment was successful
          result = PaymentModel(
            status: true,
            paymentId: paymentIntent.id,
          );
        } on StripeException catch (e) {
          logger.e('Stripe Exception: ${e.error.localizedMessage}');
          rethrow;
        } catch (e) {
          logger.e('Payment failed: $e');
          rethrow;
        }

        return result;
      },
    );
  }
  // @override
  // Future<PaymentModel> payWithApplePay({
  //   required String clientSecret,
  // }) {
  //   return internetSafeRunner<PaymentModel>(
  //     safeCallback: () async {
  //       var result = const PaymentModel();

  //       try {
  //         // Initialize Payment Sheet
  //         await Stripe.instance.initPaymentSheet(
  //           paymentSheetParameters: SetupPaymentSheetParameters(
  //             paymentIntentClientSecret: clientSecret,
  //             merchantDisplayName: 'Tribe',
  //             applePay: const PaymentSheetApplePay(
  //               merchantCountryCode: 'US',
  //             ),
  //             style: ThemeMode.system,
  //             googlePay: null,
  //           ),
  //         );
  //         logger.d('Payment Sheet Initialized with client secret: $clientSecret');

  //         // Present the Payment Sheet
  //         await Stripe.instance.presentPaymentSheet();
  //         logger.d('Payment Sheet Presented and Payment Completed');

  //         // Retrieve the payment intent to get the payment ID
  //         final paymentIntent = await Stripe.instance.retrievePaymentIntent(clientSecret);
  //         logger.d('Payment Intent ID: ${paymentIntent.id}');

  //         // If we reach here, payment was successful
  //         result = PaymentModel(
  //           status: true,
  //           paymentId: paymentIntent.id,
  //         );
  //       } on StripeException catch (e) {
  //         logger.e('Stripe Exception: ${e.error.localizedMessage}');
  //         rethrow;
  //       } catch (e) {
  //         logger.e('Payment failed: $e');
  //         rethrow;
  //       }

  //       return result;
  //     },
  //   );
  // }

  @override
  Future<PaymentModel> payWithCard({
    required String clientSecret,
  }) {
    return internetSafeRunner<PaymentModel>(
      safeCallback: () async {
        var result = const PaymentModel();
        //Create a payment method
        try {
          final paymentMethod = await Stripe.instance.createPaymentMethod(
            params: const PaymentMethodParams.card(
              paymentMethodData: PaymentMethodData(
                billingDetails: BillingDetails(),
              ),
            ),
          );
          logger.d('Payment Method: ${paymentMethod.id}');
          //Confirm the payment
          final paymentIntent = await Stripe.instance.confirmPayment(
            paymentIntentClientSecret: clientSecret,
            data: PaymentMethodParams.cardFromMethodId(
              paymentMethodData: PaymentMethodDataCardFromMethod(
                paymentMethodId: paymentMethod.id,
              ),
            ),
          );
          logger.d('Payment Intent: $paymentIntent');
          // Payment succeeded
          result = PaymentModel(
            status: true,
            paymentId: paymentIntent.id,
          );
        } on StripeException catch (e) {
          logger.e('Stripe Exception: ${e.error.localizedMessage}');
          rethrow;
        } catch (e) {
          logger.e('Payment failed: $e');
          rethrow;
        }

        return result;
      },
    );
  }

  @override
  Future<OrderDetails> getOrderDetails({
    required String paymentId,
  }) {
    return internetSafeRunner<OrderDetails>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.getRequest(
          token: 'Bearer $userToken',
          path: '${AppUrl.getOrderDetails}/$paymentId',
          query: {},
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return OrderDetails.fromJson(data);
      },
    );
  }

  @override
  Future<List<PaidTicket>> getUserTickets() {
    return internetSafeRunner<List<PaidTicket>>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.getRequest(
          token: 'Bearer $userToken',
          path: AppUrl.getUserTickets,
          query: {},
        );
        final data = result.response.data['data'] as List;
        return data.map((e) => PaidTicket.fromJson(e as Map<String, dynamic>)).toList();
      },
    );
  }
}
