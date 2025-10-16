import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/host/createevent/domain/repositories/createevent_repository.dart';

class UploadEventImageParams extends Equatable {
  const UploadEventImageParams({required this.eventId, required this.pathUrl});
  final String eventId;
  final List<File> pathUrl;

  @override
  List<Object> get props => [eventId, pathUrl];
}

@lazySingleton
class UploadEventImageUsecase extends UseCase<List<String>, UploadEventImageParams> {
  UploadEventImageUsecase({required this.repository});
  final CreateEventRepository repository;

  @override
  Future<Either<Failure, List<String>>> call(UploadEventImageParams params) {
    return repository.uploadEventImage(eventId: params.eventId, pathUrl: params.pathUrl);
  }
}
