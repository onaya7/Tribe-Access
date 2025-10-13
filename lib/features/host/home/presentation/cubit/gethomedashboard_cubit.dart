import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/host/home/data/models/hostdashboard_model.dart';
import 'package:tribe/features/host/home/domain/usecases/gethostdashboard_usecase.dart';

part 'gethomedashboard_cubit.freezed.dart';
part 'gethomedashboard_state.dart';

@lazySingleton
class GethomedashboardCubit extends Cubit<GethomedashboardState> {
  GethomedashboardCubit({required GetHostDashboardUsecase getHostDashboardUsecase})
    : _getHostDashboardUsecase = getHostDashboardUsecase,
      super(const GethomedashboardState.initial());
  final GetHostDashboardUsecase _getHostDashboardUsecase;

  Future<void> fetchDashboardData() async {
    emit(const GethomedashboardState.loading());
    final result = await _getHostDashboardUsecase(NoParams());
    result.fold(
      (failure) => emit(GethomedashboardState.error(ConvertFailureToString()(failure))),
      (data) => emit(GethomedashboardState.success(data)),
    );
  }
}
