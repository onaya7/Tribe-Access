import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/user/yourevent/data/models/userevent_model.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/geteventdetails_usecase.dart';

part 'geteventbyid_cubit.freezed.dart';
part 'geteventbyid_state.dart';

@lazySingleton
class GeteventbyidCubit extends Cubit<GeteventbyidState> {
  GeteventbyidCubit(this._getEventDetailsUsecase) : super(const GeteventbyidState.initial());

  final GetEventDetailsUsecase _getEventDetailsUsecase;

  Future<void> getEventById({required String eventId}) async {
    emit(const GeteventbyidState.loading());
    final result = await _getEventDetailsUsecase(GetEventDetailsParams(eventId: eventId));
    result.fold(
      (failure) => emit(GeteventbyidState.error(ConvertFailureToString()(failure))),
      (data) => emit(GeteventbyidState.success(data)),
    );
  }
}
