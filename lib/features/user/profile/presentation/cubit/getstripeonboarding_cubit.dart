import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/getstripeonboardingstatus_usecase.dart';

part 'getstripeonboarding_cubit.freezed.dart';
part 'getstripeonboarding_state.dart';

@lazySingleton
class GetstripeonboardingCubit extends Cubit<GetstripeonboardingState> {
  GetstripeonboardingCubit(this._getStripeOnboardingStatusUsecase) : super(const GetstripeonboardingState.initial());

  final GetStripeOnboardingStatusUsecase _getStripeOnboardingStatusUsecase;

  Future<void> getStripeOnboardingStatus() async {
    emit(const GetstripeonboardingState.loading());
    final result = await _getStripeOnboardingStatusUsecase(NoParams());
    result.fold(
      (failure) => emit(GetstripeonboardingState.error(ConvertFailureToString()(failure))),
      (data) => emit(GetstripeonboardingState.loaded(data: data)),
    );
  }
}
