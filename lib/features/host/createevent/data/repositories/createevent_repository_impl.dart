import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/host/createevent/data/datasources/createevent_remote_datasource.dart';
import 'package:tribe/features/host/createevent/data/models/cticket_request_model.dart';
import 'package:tribe/features/host/createevent/data/models/event_request_model.dart';
import 'package:tribe/features/host/createevent/data/models/event_response_model.dart';
import 'package:tribe/features/host/createevent/domain/repositories/createevent_repository.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: CreateEventRepository)
class CreateEventRepositoryImpl implements CreateEventRepository {
  const CreateEventRepositoryImpl({required this.datasource, required this.localDataStorage});
  final CreateEventRemoteDatasource datasource;

  final LocalDataStorage localDataStorage;

  @override
  Future<Either<Failure, EventResponseModel>> createEvent({required EventRequestModel body}) {
    return EitherSafeRunner()<EventResponseModel>(
      safeCallback: () async {
        final response = await datasource.createEvent(body: body);
        return response;
      },
    );
  }

  @override
  Future<Either<Failure, EventResponseModel>> editEvent({required String eventId, required EventRequestModel body}) {
    return EitherSafeRunner()<EventResponseModel>(
      safeCallback: () async {
        final response = await datasource.editEvent(eventId: eventId, body: body);
        return response;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> publishEvent({required String eventId}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final response = await datasource.publishEvent(eventId: eventId);
        return response;
      },
    );
  }

  @override
  Future<Either<Failure, List<String>>> uploadEventImage({required String eventId, required List<File> pathUrl}) {
    return EitherSafeRunner()<List<String>>(
      safeCallback: () async {
        final response = await datasource.uploadEventImage(eventId: eventId, pathUrl: pathUrl);
        return response;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> deleteEventImage({required String eventId, required String pathUrl}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final response = await datasource.deleteEventImage(eventId: eventId, pathUrl: pathUrl);
        return response;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> createTicket({required CTicketRequestModel body}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final response = await datasource.createTicket(body: body);
        return response;
      },
    );
  }
}
