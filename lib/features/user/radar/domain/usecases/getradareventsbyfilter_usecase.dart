import 'package:dartz/dartz.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
import 'package:tribe/features/user/radar/domain/repositories/radar_repository.dart';

part 'getradareventsbyfilter_usecase.freezed.dart';

@freezed
abstract class GetRadarEventsByFilterParams with _$GetRadarEventsByFilterParams {
  const factory GetRadarEventsByFilterParams({
       required String startDate,
    required String endDate,
    required FilterLocation location,
    required double priceRangeMax,
    required double searchRadiusKm,
    @Default(0.0) double priceRangeMin,
  }) = _GetRadarEventsByFilterParams;
}

@lazySingleton
class GetRadarEventsByFilterUsecase extends UseCase<EventModel, GetRadarEventsByFilterParams> {
  GetRadarEventsByFilterUsecase(this.repository);
  final RadarRepository repository;

  @override
  Future<Either<Failure, EventModel>> call(GetRadarEventsByFilterParams params) {
    return repository.getEventsByFilter(
      startDate: params.startDate,
      endDate: params.endDate,
      location: params.location,
      priceRangeMin: params.priceRangeMin,
      priceRangeMax: params.priceRangeMax,
      searchRadiusKm: params.searchRadiusKm,
    );
  }
}
