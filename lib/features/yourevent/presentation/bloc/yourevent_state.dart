part of 'yourevent_bloc.dart';

enum YourEventStatus {
  initial,
  getUserEventLoading,
  getUserEventSuccess,
  getUserEventError,
  getEventDetailsLoading,
  getEventDetailsSuccess,
  getEventDetailsError,
  saveEventLoading,
  saveEventSuccess,
  saveEventError,
  unSaveEventLoading,
  unSaveEventSuccess,
  unSaveEventError,
  getOrderSummaryLoading,
  getOrderSummarySuccess,
  getOrderSummaryError,
  incrementTicketLoading,
  incrementTicketSuccess,
  incrementTicketError,
  decrementTicketLoading,
  decrementTicketSuccess,
  decrementTicketError,
  purchaseTicketAppleLoading,
  purchaseTicketAppleSuccess,
  purchaseTicketAppleError,
  purchaseTicketCardLoading,
  purchaseTicketCardSuccess,
  purchaseTicketCardError,
  getOrderDetailsLoading,
  getOrderDetailsSuccess,
  getOrderDetailsError,
  getUserTicketsLoading,
  getUserTicketsSuccess,
  getUserTicketsError,
}

@freezed
abstract class YourEventState with _$YourEventState {
  const factory YourEventState({
    @Default(YourEventStatus.initial) YourEventStatus status,
    @Default('') String errorMessage,
    List<UserEventModel>? userEventModel,
    UserEventModel? eventDetails,
    OrderSummaryModel? orderSummary,
    PaymentModel? paymentModel,
    OrderDetails? orderDetails,
    List<PaidTicket>? paidTickets,
  }) = _YourEventState;
}
