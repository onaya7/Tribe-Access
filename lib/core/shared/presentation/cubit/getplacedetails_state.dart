part of 'getplacedetails_cubit.dart';

@freezed
class GetplacedetailsState with _$GetplacedetailsState {
  const factory GetplacedetailsState.initial() = _Initial;
  const factory GetplacedetailsState.loading() = _Loading;
  const factory GetplacedetailsState.success(PlaceDetails placeDetails) = _Loaded;
  const factory GetplacedetailsState.error(String message) = _Error;
}
