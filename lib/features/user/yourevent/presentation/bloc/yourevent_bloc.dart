import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/constants/enums.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/yourevent/data/models/orderdetails_model.dart';
import 'package:tribe/features/user/yourevent/data/models/ordersummary_model.dart';
import 'package:tribe/features/user/yourevent/data/models/paidticket_model.dart';
import 'package:tribe/features/user/yourevent/data/models/payment_model.dart';
import 'package:tribe/features/user/yourevent/data/models/userevent_model.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/geteventdetails_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/getorderdetails_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/getordersummary_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/getuserevent_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/getusertickets_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/purchaseticket_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/saveevent_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/unsaveevent_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/updateordersummary_usecase.dart';

part 'yourevent_bloc.freezed.dart';
part 'yourevent_event.dart';
part 'yourevent_state.dart';

@lazySingleton
class YoureventBloc extends Bloc<YourEvent, YourEventState> {
  YoureventBloc({
    required GetUserEventUsecase getUserEventUsecase,
    required GetEventDetailsUsecase getEventDetailsUsecase,
    required SaveEventUsecase saveEventUsecase,
    required UnSaveEventUsecase unSaveEventUsecase,
    required GetOrderSummaryUsecase getOrderSummaryUsecase,
    required UpdateOrderSummaryUsecase updateOrderSummaryUsecase,
    required PurchaseTicketUsecase purchaseTicketUsecase,
    required GetOrderDetailsUsecase getOrderDetailsUsecase,
    required GetUserTicketsUsecase getUserTicketsUsecase,
  }) : _getUserTicketsUsecase = getUserTicketsUsecase,
       _getOrderDetailsUsecase = getOrderDetailsUsecase,
       _purchaseTicketUsecase = purchaseTicketUsecase,
       _updateOrderSummaryUsecase = updateOrderSummaryUsecase,
       _getOrderSummaryUsecase = getOrderSummaryUsecase,
       _unSaveEventUsecase = unSaveEventUsecase,
       _saveEventUsecase = saveEventUsecase,
       _getEventDetailsUsecase = getEventDetailsUsecase,
       _getUserEventUsecase = getUserEventUsecase,
       super(const YourEventState()) {
    on<GetUserEvent>(_getUserEvent);
    on<GetEventDetails>(_getEventDetails);
    on<SaveEvent>(_saveEvent);
    on<UnSaveEvent>(_unSaveEvent);
    on<GetOrderSummary>(_getOrderSummary);
    on<IncrementTicket>(_incrementTicket);
    on<DecrementTicket>(_decrementTicket);
    on<PurchaseTicketApple>(_purchaseTicketApple);
    on<PurchaseTicketCard>(_purchaseTicketCard);
    on<PurchaseTicketRsvp>(_purchaseTicketRsvp);
    on<GetOrderDetails>(_getOrderDetails);
    on<GetUserTickets>(_getUserTickets);
  }

  final GetUserEventUsecase _getUserEventUsecase;

  final GetEventDetailsUsecase _getEventDetailsUsecase;

  final SaveEventUsecase _saveEventUsecase;

  final UnSaveEventUsecase _unSaveEventUsecase;

  final GetOrderSummaryUsecase _getOrderSummaryUsecase;

  final UpdateOrderSummaryUsecase _updateOrderSummaryUsecase;

  final PurchaseTicketUsecase _purchaseTicketUsecase;

  final GetOrderDetailsUsecase _getOrderDetailsUsecase;

  final GetUserTicketsUsecase _getUserTicketsUsecase;

  // This method is called when the GetUserEvent is dispatched
  FutureOr<void> _getUserEvent(GetUserEvent event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.getUserEventLoading));
    final result = await _getUserEventUsecase(GetUserEventParams(status: event.status));
    result.fold(
      (failure) => emit(
        state.copyWith(status: YourEventStatus.getUserEventError, errorMessage: ConvertFailureToString()(failure)),
      ),
      (userEventModel) =>
          emit(state.copyWith(status: YourEventStatus.getUserEventSuccess, userEventModel: userEventModel)),
    );
  }

  // This method is called when the GetEventDetails is dispatched
  FutureOr<void> _getEventDetails(GetEventDetails event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.getEventDetailsLoading));
    final result = await _getEventDetailsUsecase(GetEventDetailsParams(eventId: event.eventId));
    result.fold(
      (failure) => emit(
        state.copyWith(status: YourEventStatus.getEventDetailsError, errorMessage: ConvertFailureToString()(failure)),
      ),
      (eventModel) => emit(state.copyWith(status: YourEventStatus.getEventDetailsSuccess, eventDetails: eventModel)),
    );
  }

  // This method is called when the SaveEvent is dispatched
  FutureOr<void> _saveEvent(SaveEvent event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.saveEventLoading));
    final result = await _saveEventUsecase(SaveEventParams(eventId: event.eventId));
    result.fold(
      (failure) =>
          emit(state.copyWith(status: YourEventStatus.saveEventError, errorMessage: ConvertFailureToString()(failure))),
      (eventModel) => emit(state.copyWith(status: YourEventStatus.saveEventSuccess)),
    );
  }

  // This method is called when the UnSaveEvent is dispatched
  FutureOr<void> _unSaveEvent(UnSaveEvent event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.unSaveEventLoading));
    final result = await _unSaveEventUsecase(UnSaveEventParams(eventId: event.eventId));
    result.fold(
      (failure) => emit(
        state.copyWith(status: YourEventStatus.unSaveEventError, errorMessage: ConvertFailureToString()(failure)),
      ),
      (eventModel) => emit(state.copyWith(status: YourEventStatus.unSaveEventSuccess)),
    );
  }

  // This method is called when the GetOrderSummary is dispatched
  FutureOr<void> _getOrderSummary(GetOrderSummary event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.getOrderSummaryLoading));
    final result = await _getOrderSummaryUsecase(GetOrderSummaryParams(eventId: event.eventId));
    result.fold(
      (failure) => emit(
        state.copyWith(status: YourEventStatus.getOrderSummaryError, errorMessage: ConvertFailureToString()(failure)),
      ),
      (orderSummaryModel) =>
          emit(state.copyWith(status: YourEventStatus.getOrderSummarySuccess, orderSummary: orderSummaryModel)),
    );
  }

  // This method is called when the IncrementTicket is dispatched
  FutureOr<void> _incrementTicket(IncrementTicket event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.incrementTicketLoading));

    final result = await _updateOrderSummaryUsecase(
      UpdateOrderSummaryParams(eventId: event.eventId, ticketQuantities: event.ticketQuantities),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(status: YourEventStatus.incrementTicketError, errorMessage: ConvertFailureToString()(failure)),
      ),
      (orderSummaryModel) =>
          emit(state.copyWith(status: YourEventStatus.incrementTicketSuccess, orderSummary: orderSummaryModel)),
    );
  }

  // This method is called when the DecrementTicket is dispatched
  FutureOr<void> _decrementTicket(DecrementTicket event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.decrementTicketLoading));

    final result = await _updateOrderSummaryUsecase(
      UpdateOrderSummaryParams(eventId: event.eventId, ticketQuantities: event.ticketQuantities),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(status: YourEventStatus.decrementTicketError, errorMessage: ConvertFailureToString()(failure)),
      ),
      (orderSummaryModel) =>
          emit(state.copyWith(status: YourEventStatus.decrementTicketSuccess, orderSummary: orderSummaryModel)),
    );
  }

  // This method is called when the PurchaseTicketApple is dispatched
  FutureOr<void> _purchaseTicketApple(PurchaseTicketApple event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.purchaseTicketAppleLoading));

    final result = await _purchaseTicketUsecase(
      PurchaseTicketParams(
        eventId: event.eventid,
        ticketQuantities: event.ticketQuantities,
        type: PaymentType.applePay,
      ),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: YourEventStatus.purchaseTicketAppleError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (paymentModel) =>
          emit(state.copyWith(status: YourEventStatus.purchaseTicketAppleSuccess, paymentModel: paymentModel)),
    );
  }

  // This method is called when the PurchaseTicketCard is dispatched
  FutureOr<void> _purchaseTicketCard(PurchaseTicketCard event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.purchaseTicketCardLoading));

    final result = await _purchaseTicketUsecase(
      PurchaseTicketParams(eventId: event.eventid, ticketQuantities: event.ticketQuantities, type: PaymentType.card),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: YourEventStatus.purchaseTicketCardError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (paymentModel) =>
          emit(state.copyWith(status: YourEventStatus.purchaseTicketCardSuccess, paymentModel: paymentModel)),
    );
  }

  // This method is called when the PurchaseTicketRsvp is dispatched
  FutureOr<void> _purchaseTicketRsvp(PurchaseTicketRsvp event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.purchaseTicketRsvpLoading));

    final result = await _purchaseTicketUsecase(PurchaseTicketParams(eventId: event.eventid, type: PaymentType.rsvp));
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: YourEventStatus.purchaseTicketRsvpError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (paymentModel) =>
          emit(state.copyWith(status: YourEventStatus.purchaseTicketRsvpSuccess, paymentModel: paymentModel)),
    );
  }

  // This method is called when the GetOrderDetails is dispatched
  FutureOr<void> _getOrderDetails(GetOrderDetails event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.getOrderDetailsLoading));

    final result = await _getOrderDetailsUsecase(GetOrderDetailsParams(paymentId: event.paymentId));
    result.fold(
      (failure) => emit(
        state.copyWith(status: YourEventStatus.getOrderDetailsError, errorMessage: ConvertFailureToString()(failure)),
      ),
      (orderDetails) =>
          emit(state.copyWith(status: YourEventStatus.getOrderDetailsSuccess, orderDetails: orderDetails)),
    );
  }

  // This method is called when the GetUserTickets is dispatched
  FutureOr<void> _getUserTickets(GetUserTickets event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.getUserTicketsLoading));

    final result = await _getUserTicketsUsecase(NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(status: YourEventStatus.getUserTicketsError, errorMessage: ConvertFailureToString()(failure)),
      ),
      (paidTickets) => emit(state.copyWith(status: YourEventStatus.getUserTicketsSuccess, paidTickets: paidTickets)),
    );
  }
}
