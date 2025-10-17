import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/profile/data/models/payout_model.dart';
import 'package:tribe/features/user/profile/domain/usecases/getuserpayout_usecase.dart';

part 'getuserpayouts_cubit.freezed.dart';
part 'getuserpayouts_state.dart';

@lazySingleton
class GetuserpayoutsCubit extends Cubit<GetuserpayoutsState> {
  GetuserpayoutsCubit(this._getUserPayoutUsecase) : super(const GetuserpayoutsState.initial());

  final GetUserPayoutUsecase _getUserPayoutUsecase;

  Future<void> getUserPayouts() async {
    emit(const GetuserpayoutsState.loading());
    final result = await _getUserPayoutUsecase(NoParams());
    result.fold(
      (failure) => emit(GetuserpayoutsState.error(ConvertFailureToString()(failure))),
      (payouts) => emit(GetuserpayoutsState.loaded(payouts)),
    );
  }
}
