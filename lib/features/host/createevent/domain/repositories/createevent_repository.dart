import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/host/createevent/data/models/cticket_request_model.dart';
import 'package:tribe/features/host/createevent/data/models/event_request_model.dart';
import 'package:tribe/features/host/createevent/data/models/event_response_model.dart';

abstract class CreateEventRepository {
  Future<Either<Failure, EventResponseModel>> createEvent({required EventRequestModel body});
  Future<Either<Failure, EventResponseModel>> editEvent({required String eventId, required EventRequestModel body});
  Future<Either<Failure, bool>> publishEvent({required String eventId});
  Future<Either<Failure, List<String>>> uploadEventImage({required String eventId, required List<File> pathUrl});
  Future<Either<Failure, bool>> deleteEventImage({required String eventId, required String pathUrl});
  Future<Either<Failure, bool>> createTicket({required CTicketRequestModel body});
}
