import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/host/createevent/domain/usecases/publishevent_usecase.dart';

part 'publishevent_cubit.freezed.dart';
part 'publishevent_state.dart';

@lazySingleton
class PublisheventCubit extends Cubit<PublisheventState> {
  PublisheventCubit(this._publishEventUsecase) : super(const PublisheventState.initial());

  final PublishEventUsecase _publishEventUsecase;

  Future<void> publishEvent({required String eventId}) async {
    emit(const PublisheventState.loading());
    final result = await _publishEventUsecase(PublishEventParams(eventId: eventId));
    result.fold(
      (failure) => emit(PublisheventState.error(ConvertFailureToString()(failure))),
      (data) => emit(const PublisheventState.success()),
    );
  }
}
