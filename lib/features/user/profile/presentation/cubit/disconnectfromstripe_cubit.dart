import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/disconnectfromstripe_usecase.dart';

part 'disconnectfromstripe_cubit.freezed.dart';
part 'disconnectfromstripe_state.dart';

@lazySingleton
class DisconnectfromstripeCubit extends Cubit<DisconnectfromstripeState> {
  DisconnectfromstripeCubit(this._disconnectfromStripeUsecase) : super(const DisconnectfromstripeState.initial());

  final DisconnectfromStripeUsecase _disconnectfromStripeUsecase;

  Future<void> disconnectFromStripe() async {
    emit(const DisconnectfromstripeState.loading());
    final result = await _disconnectfromStripeUsecase(NoParams());
    result.fold(
      (failure) => emit(DisconnectfromstripeState.error(ConvertFailureToString()(failure))),
      (data) => emit(DisconnectfromstripeState.loaded(data: data)),
    );
  }
}
