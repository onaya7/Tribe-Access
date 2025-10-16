import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'createticket_state.dart';
part 'createticket_cubit.freezed.dart';

class CreateticketCubit extends Cubit<CreateticketState> {
  CreateticketCubit() : super(CreateticketState.initial());
}
