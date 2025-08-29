import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/constants/enums.dart';

part 'appview_cubit.freezed.dart';
part 'appview_state.dart';

@lazySingleton
class AppviewCubit extends Cubit<AppviewState> {
  AppviewCubit() : super(const AppviewState.initial());

  void toggleView({required AppView type}) {
    emit(AppviewState.setView(type: type));
  }
}
