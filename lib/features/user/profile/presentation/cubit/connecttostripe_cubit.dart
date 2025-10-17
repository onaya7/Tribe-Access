import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/connecttostripe_usecase.dart';

part 'connecttostripe_cubit.freezed.dart';
part 'connecttostripe_state.dart';

@lazySingleton
class ConnecttostripeCubit extends Cubit<ConnecttostripeState> {
  ConnecttostripeCubit(this._connectToStripeUsecase) : super(const ConnecttostripeState.initial());

  final ConnectToStripeUsecase _connectToStripeUsecase;

  Future<void> connectToStripe() async {
    emit(const ConnecttostripeState.loading());
    final result = await _connectToStripeUsecase(NoParams());
    result.fold(
      (failure) => emit(ConnecttostripeState.error(ConvertFailureToString()(failure))),
      (data) => emit(ConnecttostripeState.loaded(data)),
    );
  }
}
