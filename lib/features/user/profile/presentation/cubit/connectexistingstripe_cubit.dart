import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/connectexistingstripe_usecase.dart';

part 'connectexistingstripe_cubit.freezed.dart';
part 'connectexistingstripe_state.dart';

@lazySingleton
class ConnectexistingstripeCubit extends Cubit<ConnectexistingstripeState> {
  ConnectexistingstripeCubit(this._connectExistingStripeUsecase) : super(const ConnectexistingstripeState.initial());

  final ConnectExistingStripeUsecase _connectExistingStripeUsecase;
  Future<void> connectExistingStripe() async {
    emit(const ConnectexistingstripeState.loading());
    final result = await _connectExistingStripeUsecase(NoParams());
    result.fold(
      (failure) => emit(ConnectexistingstripeState.error(ConvertFailureToString()(failure))),
      (data) => emit(ConnectexistingstripeState.loaded(data)),
    );
  }
}
