import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/host/createevent/domain/repositories/createevent_repository.dart';

class DeleteEventImageParams extends Equatable {
  const DeleteEventImageParams({required this.eventId, required this.pathUrl});
  final String eventId;
  final List<File> pathUrl;

  @override
  List<Object> get props => [eventId, pathUrl];
}

@lazySingleton
class DeleteEventImageUsecase extends UseCase<bool, DeleteEventImageParams> {
  DeleteEventImageUsecase({required this.repository});
  final CreateEventRepository repository;

  @override
  Future<Either<Failure, bool>> call(DeleteEventImageParams params) {
    return repository.uploadEventImage(eventId: params.eventId, pathUrl: params.pathUrl);
  }
}
