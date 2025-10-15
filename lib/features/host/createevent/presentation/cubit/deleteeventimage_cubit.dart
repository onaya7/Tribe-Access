import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/host/createevent/domain/usecases/deleteeventimage_usecase.dart';

part 'deleteeventimage_cubit.freezed.dart';
part 'deleteeventimage_state.dart';

@lazySingleton
class DeleteeventimageCubit extends Cubit<DeleteeventimageState> {
  DeleteeventimageCubit(this._deleteEventImageUsecase) : super(const DeleteeventimageState.initial());

  final DeleteEventImageUsecase _deleteEventImageUsecase;

  Future<void> deleteEventImage({required String eventId, required List<File> pathUrl}) async {
    emit(const DeleteeventimageState.loading());
    final result = await _deleteEventImageUsecase(DeleteEventImageParams(eventId: eventId, pathUrl: pathUrl));
    result.fold(
      (failure) => emit(DeleteeventimageState.error(ConvertFailureToString()(failure))),
      (data) => emit(const DeleteeventimageState.success()),
    );
  }
}
