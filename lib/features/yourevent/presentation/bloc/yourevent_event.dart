part of 'yourevent_bloc.dart';

@freezed
class YourEvent with _$YourEvent {
  const factory YourEvent.getUserEvent({required String status}) = GetUserEvent;

  const factory YourEvent.getEventDetails({required String eventId}) = GetEventDetails;

  const factory YourEvent.saveEvent({required String eventId}) = SaveEvent;

  const factory YourEvent.unSaveEvent({required String eventId}) = UnSaveEvent;

  const factory YourEvent.getOrderSummary({required String eventId}) = GetOrderSummary;

  const factory YourEvent.incrementTicket({required String eventId, required Map<String, int> ticketQuantities}) =
      IncrementTicket;
  const factory YourEvent.decrementTicket({required String eventId, required Map<String, int> ticketQuantities}) =
      DecrementTicket;

  const factory YourEvent.purchaseTicketApple({required String eventid, required Map<String, int> ticketQuantities, required PaymentType type}) =
      PurchaseTicketApple;

  const factory YourEvent.purchaseTicketCard({required String eventid, required Map<String, int> ticketQuantities, required PaymentType type}) =
      PurchaseTicketCard;

  const factory YourEvent.purchaseTicketRsvp({required String eventid, required PaymentType type}) = 
      PurchaseTicketRsvp;

  const factory YourEvent.getOrderDetails({required String paymentId}) = GetOrderDetails;

  const factory YourEvent.getUserTickets() = GetUserTickets;
}
