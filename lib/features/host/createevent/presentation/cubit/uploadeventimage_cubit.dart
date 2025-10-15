import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/host/createevent/domain/usecases/uploadeventimage_usecase.dart';

part 'uploadeventimage_cubit.freezed.dart';
part 'uploadeventimage_state.dart';

@lazySingleton
class UploadeventimageCubit extends Cubit<UploadeventimageState> {
  UploadeventimageCubit(this._uploadEventImageUsecase) : super(const UploadeventimageState.initial());

  final UploadEventImageUsecase _uploadEventImageUsecase;

  Future<void> uploadEventImage({required String eventId, required List<File> pathUrl}) async {
    emit(const UploadeventimageState.loading());
    final result = await _uploadEventImageUsecase(UploadEventImageParams(eventId: eventId, pathUrl: pathUrl));
    result.fold(
      (failure) => emit(UploadeventimageState.error(ConvertFailureToString()(failure))),
      (data) => emit(const UploadeventimageState.success()),
    );
  }
}
