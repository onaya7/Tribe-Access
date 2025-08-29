import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/domain/entities/filter_location.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
import 'package:tribe/features/user/radar/domain/usecases/geteventbyid_usecase.dart';
import 'package:tribe/features/user/radar/domain/usecases/geteventwithcoordinate_usecase.dart';
import 'package:tribe/features/user/radar/domain/usecases/getradareventsbyfilter_usecase.dart';
import 'package:tribe/features/user/radar/presentation/bloc/radarbloc/radar_bloc.dart';

// Mock classes
class MockGetEventWithCoordinateUsecase extends Mock
    implements GetEventWithCoordinateUsecase {}

class MockGetEventByIdUsecase extends Mock implements GetEventByIdUsecase {}

class MockGetRadarEventsByFilterUsecase extends Mock
    implements GetRadarEventsByFilterUsecase {}

void main() {
  late RadarBloc radarBloc;
  late MockGetEventWithCoordinateUsecase mockGetEventWithCoordinateUsecase;
  late MockGetEventByIdUsecase mockGetEventByIdUsecase;
  late MockGetRadarEventsByFilterUsecase mockGetRadarEventsByFilterUsecase;

  setUp(() {
    mockGetEventWithCoordinateUsecase = MockGetEventWithCoordinateUsecase();
    mockGetEventByIdUsecase = MockGetEventByIdUsecase();
    mockGetRadarEventsByFilterUsecase = MockGetRadarEventsByFilterUsecase();

    radarBloc = RadarBloc(
      getEventWithCoordinateUsecase: mockGetEventWithCoordinateUsecase,
      getEventByIdUsecase: mockGetEventByIdUsecase,
      getRadarEventsByFilterUsecase: mockGetRadarEventsByFilterUsecase,
    );
  });

  tearDown(() {
    radarBloc.close();
  });

  group('RadarBloc full tests', () {
    test('initial state is correct', () {
      expect(radarBloc.state.status, RadarStatus.initial);
    });

    test(
      'emit [getEventWithCoordinatesLoading, getEventWithCoordinatesSuccess] when GetEventWithCoordinateEvent is added',
      () async {
        // Arrange: Mock the use case to return a successful response
        when(
          () => mockGetEventWithCoordinateUsecase(
            const GetEventWithCoordinateParams(
              longitude: '3.12',
              latitude: '4.3',
              radius: '18.0',
            ),
          ),
        ).thenAnswer((_) async => const Right(EventModel()));

        // Act: Add the event to the BLoC
        radarBloc.add(
          const GetEventWithCoordinateEvent(
            longitude: '3.12',
            latitude: '4.3',
            radius: '18.0',
          ),
        );

        // Assert: Expect the correct sequence of states
        await expectLater(
          radarBloc.stream,
          emitsInOrder([
            const RadarState.dataLoaded(
              status: RadarStatus.getEventWithCoordinatesLoading,
            ),
            const RadarState.dataLoaded(
              status: RadarStatus.getEventWithCoordinatesSuccess,
              coordinateEventModel: EventModel(),
            ),
          ]),
        );
      },
    );

    test(
      'emit [getEventWithCoordinatesError] when GetEventWithCoordinateEvent fails',
      () async {
        // Arrange: Simulate a failed response
        when(
          () => mockGetEventWithCoordinateUsecase(
            const GetEventWithCoordinateParams(
              longitude: '3.12',
              latitude: '4.3',
              radius: '18.0',
            ),
          ),
        ).thenAnswer(
          (_) async => const Left(Failure.serverError('Server Failure')),
        );

        // Act: Add the event to the BLoC
        radarBloc.add(
          const GetEventWithCoordinateEvent(
            longitude: '3.12',
            latitude: '4.3',
            radius: '18.0',
          ),
        );

        // Assert: Expect the error state after loading state
        await expectLater(
          radarBloc.stream,
          emitsInOrder([
            const RadarState.dataLoaded(
              status: RadarStatus.getEventWithCoordinatesLoading,
            ),
            const RadarState.dataLoaded(
              status: RadarStatus.getEventWithCoordinatesError,
              errorMessage: 'Server Failure',
            ),
          ]),
        );
      },
    );

    test(
      'emit [getEventByIdLoading, getEventByIdSuccess] when GetEventByIdEvent is added',
      () async {
        // Arrange: Mock the use case to return a successful response
        when(
          () => mockGetEventByIdUsecase(const GetEventByIdParams(id: '1')),
        ).thenAnswer((_) async => const Right(Event()));

        // Act: Add the event to the BLoC
        radarBloc.add(const GetEventByIdEvent(id: '1'));

        // Assert: Expect the correct sequence of states
        await expectLater(
          radarBloc.stream,
          emitsInOrder([
            const RadarState.dataLoaded(
              status: RadarStatus.getEventByIdLoading,
            ),
            const RadarState.dataLoaded(
              status: RadarStatus.getEventByIdSuccess,
              event: Event(),
            ),
          ]),
        );
      },
    );

    test('emit [getEventByIdError] when GetEventByIdEvent fails', () async {
      // Arrange: Simulate a failed response
      when(
        () => mockGetEventByIdUsecase(const GetEventByIdParams(id: '1')),
      ).thenAnswer(
        (_) async => const Left(Failure.serverError('Server Failure')),
      );

      // Act: Add the event to the BLoC
      radarBloc.add(const GetEventByIdEvent(id: '1'));

      // Assert: Expect the error state after loading state
      await expectLater(
        radarBloc.stream,
        emitsInOrder([
          const RadarState.dataLoaded(status: RadarStatus.getEventByIdLoading),
          const RadarState.dataLoaded(
            status: RadarStatus.getEventByIdError,
            errorMessage: 'Server Failure',
          ),
        ]),
      );
    });

    test(
      'emit [getEventsByFilterLoading, getEventsByFilterSuccess] when GetEventsByFilterEvent is added',
      () async {
        // Arrange: Mock the use case to return a successful response
        final startDate = DateTime.now();
        final endDate = DateTime.now().add(const Duration(days: 1));
        const double priceRangeMax = 20;
        const double priceRangeMin = 5;
        const double searchRadius = 10;
        const location = FilterLocation(
          type: LocationFilterType.string,
          name: 'Toronto',
        );
        when(
          () => mockGetRadarEventsByFilterUsecase(
            GetRadarEventsByFilterParams(
              startDate: startDate.toUtc().toIso8601String(),
              endDate: endDate.toUtc().toIso8601String(),
              priceRangeMax: priceRangeMax,
              priceRangeMin: priceRangeMin,
              searchRadiusKm: searchRadius,
              location: location,
            ),
          ),
        ).thenAnswer((_) async => const Right(EventModel()));

        // Act: Add the event to the BLoC
        radarBloc.add(
          GetEventsByFilterEvent(
            startDate: startDate.toUtc().toIso8601String(),
            endDate: endDate.toUtc().toIso8601String(),
            priceRangeMax: priceRangeMax,
            priceRangeMin: priceRangeMin,
            searchRadiusKm: searchRadius,
            location: location,
          ),
        );

        // Assert: Expect the correct sequence of states
        await expectLater(
          radarBloc.stream,
          emitsInOrder([
            // Loading state should NOT have coordinateEventModel yet
            const RadarState.dataLoaded(
              status: RadarStatus.getEventsByFilterLoading,
            ),
            // Success state should have the coordinateEventModel
            const RadarState.dataLoaded(
              status: RadarStatus.getEventsByFilterSuccess,
              coordinateEventModel: EventModel(),
            ),
          ]),
        );
      },
    );

    test(
      'emit [getEventsByFilterError] when GetEventsByFilterEvent fails',
      () async {
        // Arrange: Simulate a failed response
        final startDate = DateTime.now();
        final endDate = DateTime.now().add(const Duration(days: 1));
        const double priceRangeMax = 20;
        const double priceRangeMin = 5;
        const double searchRadius = 10;
        const location = FilterLocation(
          type: LocationFilterType.string,
          name: 'Toronto',
        );
        when(
          () => mockGetRadarEventsByFilterUsecase(
            GetRadarEventsByFilterParams(
              startDate: startDate.toUtc().toIso8601String(),
              endDate: endDate.toUtc().toIso8601String(),
              priceRangeMax: priceRangeMax,
              priceRangeMin: priceRangeMin,
              searchRadiusKm: searchRadius,
              location: location,
            ),
          ),
        ).thenAnswer(
          (_) async => const Left(Failure.serverError('Server Failure')),
        );

        // Act: Add the event to the BLoC
        radarBloc.add(
          GetEventsByFilterEvent(
            startDate: startDate.toUtc().toIso8601String(),
            endDate: endDate.toUtc().toIso8601String(),
            priceRangeMax: priceRangeMax,
            priceRangeMin: priceRangeMin,
            searchRadiusKm: searchRadius,
            location: location,
          ),
        );

        // Assert: Expect the error state after loading state
        await expectLater(
          radarBloc.stream,
          emitsInOrder([
            const RadarState.dataLoaded(
              status: RadarStatus.getEventsByFilterLoading,
            ),
            const RadarState.dataLoaded(
              status: RadarStatus.getEventsByFilterError,
              errorMessage: 'Server Failure',
            ),
          ]),
        );
      },
    );
  });
}
