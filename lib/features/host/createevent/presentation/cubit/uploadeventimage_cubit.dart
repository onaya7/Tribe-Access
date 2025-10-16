import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/host/createevent/domain/usecases/uploadeventimage_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/geteventdetails_usecase.dart';

part 'uploadeventimage_cubit.freezed.dart';
part 'uploadeventimage_state.dart';

@lazySingleton
class UploadeventimageCubit extends Cubit<UploadeventimageState> {
  UploadeventimageCubit(this._uploadEventImageUsecase, this._getEventDetailsUsecase)
    : super(const UploadeventimageState.initial());

  final UploadEventImageUsecase _uploadEventImageUsecase;
  final GetEventDetailsUsecase _getEventDetailsUsecase;

  Future<void> uploadEventImage({required String eventId, required List<File> pathUrl}) async {
    emit(const UploadeventimageState.loading());
    final result = await _uploadEventImageUsecase(UploadEventImageParams(eventId: eventId, pathUrl: pathUrl));
    result.fold(
      (failure) {
        final currentData = state.maybeWhen(orElse: () => <String>[], success: (data) => data);
        emit(UploadeventimageState.error(ConvertFailureToString()(failure), currentData));
        updateEventImage(eventId: eventId);
      },
      (data) {
        updateEventImage(eventId: eventId);
      },
    );
  }

  Future<void> updateEventImage({required String eventId}) async {
    emit(const UploadeventimageState.loading());
    final result = await _getEventDetailsUsecase(GetEventDetailsParams(eventId: eventId));
    result.fold(
      (failure) {
        final currentData = state.maybeWhen(orElse: () => <String>[], success: (data) => data);
        emit(UploadeventimageState.error(ConvertFailureToString()(failure), currentData));
      },
      (data) {
        emit(UploadeventimageState.success(data.event?.imageUrls ?? []));
      },
    );
  }
}
