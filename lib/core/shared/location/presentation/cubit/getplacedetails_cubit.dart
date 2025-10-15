import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/shared/location/data/models/placesdetails_model.dart';
import 'package:tribe/core/shared/location/domain/usecases/getplacedetails_usecase.dart';

part 'getplacedetails_cubit.freezed.dart';
part 'getplacedetails_state.dart';

@lazySingleton
class GetplacedetailsCubit extends Cubit<GetplacedetailsState> {
  GetplacedetailsCubit({required GetPlaceDetailsUsecase getPlaceDetailsUsecase})
    : _getPlaceDetailsUsecase = getPlaceDetailsUsecase,
      super(const GetplacedetailsState.initial());

  final GetPlaceDetailsUsecase _getPlaceDetailsUsecase;

  Future<void> getPlaceDetails(String placeId) async {
    emit(const GetplacedetailsState.loading());
    final result = await _getPlaceDetailsUsecase(GetPlaceDetailsParams(placeId: placeId));
    result.fold(
      (failure) => emit(GetplacedetailsState.error(failure.toString())),
      (placeDetails) => emit(GetplacedetailsState.success(placeDetails)),
    );
  }
}
