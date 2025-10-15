import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/core/shared/location/domain/entities/user_location.dart';
import 'package:tribe/core/shared/location/domain/usecases/get_current_location_usecase.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventbyid_usecase.dart';
import 'package:tribe/features/user/radar/domain/usecases/geteventwithcoordinate_usecase.dart';
import 'package:tribe/features/user/radar/domain/usecases/getradareventsbyfilter_usecase.dart';
import 'package:tribe/features/user/radar/presentation/bloc/radarbloc/radar_bloc.dart';

// Mock classes
class MockGetEventWithCoordinateUsecase extends Mock
    implements GetEventWithCoordinateUsecase {}

class MockGetEventByIdUsecase extends Mock implements GetEventByIdUsecase {}

class MockGetRadarEventsByFilterUsecase extends Mock
    implements GetRadarEventsByFilterUsecase {}

class MockGetCurrentLocationUsecase extends Mock
    implements GetCurrentLocationUsecase {}

void main() {
  late RadarBloc radarBloc;
  late MockGetEventWithCoordinateUsecase mockGetEventWithCoordinateUsecase;
  late MockGetEventByIdUsecase mockGetEventByIdUsecase;
  late MockGetRadarEventsByFilterUsecase mockGetRadarEventsByFilterUsecase;
  late MockGetCurrentLocationUsecase mockGetCurrentLocationUsecase;

  setUpAll(() {
    // Register fallback values for mocktail
    registerFallbackValue(
      const GetEventWithCoordinateParams(
        latitude: '0',
        longitude: '0',
        radius: '100',
      ),
    );
    registerFallbackValue(const GetEventByIdParams(id: ''));
    registerFallbackValue(
      const GetRadarEventsByFilterParams(
        startDate: '',
        endDate: '',
        location: FilterLocation(
          type: LocationFilterType.coordinates,
          coordinates: [0, 0],
        ),
        priceRangeMax: 0,
        searchRadiusKm: 0,
      ),
    );
    registerFallbackValue(NoParams());
  });

  setUp(() {
    mockGetEventWithCoordinateUsecase = MockGetEventWithCoordinateUsecase();
    mockGetEventByIdUsecase = MockGetEventByIdUsecase();
    mockGetRadarEventsByFilterUsecase = MockGetRadarEventsByFilterUsecase();
    mockGetCurrentLocationUsecase = MockGetCurrentLocationUsecase();

    radarBloc = RadarBloc(
      getEventWithCoordinateUsecase: mockGetEventWithCoordinateUsecase,
      getEventByIdUsecase: mockGetEventByIdUsecase,
      getRadarEventsByFilterUsecase: mockGetRadarEventsByFilterUsecase,
      getCurrentLocationUsecase: mockGetCurrentLocationUsecase,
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

    group('GetEventsWithCurrentLocationEvent', () {
      const mockUserLocation = UserLocation(
        latitude: 43.6532,
        longitude: -79.3832,
        address: 'Toronto, ON, Canada',
      );
      const mockEventModel = EventModel(events: []);

      test(
        'emit [getEventsWithCurrentLocationLoading, getEventsWithCurrentLocationSuccess] when GetEventsWithCurrentLocationEvent is added successfully',
        () async {
          // Arrange: Mock successful location and event responses
          when(
            () => mockGetCurrentLocationUsecase(NoParams()),
          ).thenAnswer((_) async => const Right(mockUserLocation));
          when(
            () => mockGetEventWithCoordinateUsecase(any()),
          ).thenAnswer((_) async => const Right(mockEventModel));

          // Act: Add the event
          radarBloc.add(const RadarEvent.getEventsWithCurrentLocation());

          // Assert: Expect loading then success state
          await expectLater(
            radarBloc.stream,
            emitsInOrder([
              const RadarState.dataLoaded(
                status: RadarStatus.getEventsWithCurrentLocationLoading,
              ),
              const RadarState.dataLoaded(
                status: RadarStatus.getEventsWithCurrentLocationSuccess,
                coordinateEventModel: mockEventModel,
              ),
            ]),
          );

          // Verify that the usecases were called with correct parameters
          verify(() => mockGetCurrentLocationUsecase(NoParams())).called(1);
          verify(
            () => mockGetEventWithCoordinateUsecase(
              GetEventWithCoordinateParams(
                latitude: mockUserLocation.latitude.toString(),
                longitude: mockUserLocation.longitude.toString(),
                radius: '100',
              ),
            ),
          ).called(1);
        },
      );

      test(
        'emit [getEventsWithCurrentLocationLoading, getEventsWithCurrentLocationError] when location fails',
        () async {
          // Arrange: Mock location failure
          when(() => mockGetCurrentLocationUsecase(NoParams())).thenAnswer(
            (_) async => const Left(Failure.serverError('Location error')),
          );

          // Act: Add the event
          radarBloc.add(const RadarEvent.getEventsWithCurrentLocation());

          // Assert: Expect loading then error state
          await expectLater(
            radarBloc.stream,
            emitsInOrder([
              const RadarState.dataLoaded(
                status: RadarStatus.getEventsWithCurrentLocationLoading,
              ),
              const RadarState.dataLoaded(
                status: RadarStatus.getEventsWithCurrentLocationError,
                errorMessage: 'Location error',
              ),
            ]),
          );

          // Verify location usecase was called but not event usecase
          verify(() => mockGetCurrentLocationUsecase(NoParams())).called(1);
          verifyNever(() => mockGetEventWithCoordinateUsecase(any()));
        },
      );

      test(
        'emit [getEventsWithCurrentLocationLoading, getEventsWithCurrentLocationError] when events fetch fails after successful location',
        () async {
          // Arrange: Mock successful location but failed events
          when(
            () => mockGetCurrentLocationUsecase(NoParams()),
          ).thenAnswer((_) async => const Right(mockUserLocation));
          when(() => mockGetEventWithCoordinateUsecase(any())).thenAnswer(
            (_) async => const Left(Failure.serverError('Events error')),
          );

          // Act: Add the event
          radarBloc.add(const RadarEvent.getEventsWithCurrentLocation());

          // Assert: Expect loading then error state
          await expectLater(
            radarBloc.stream,
            emitsInOrder([
              const RadarState.dataLoaded(
                status: RadarStatus.getEventsWithCurrentLocationLoading,
              ),
              const RadarState.dataLoaded(
                status: RadarStatus.getEventsWithCurrentLocationError,
                errorMessage: 'Events error',
              ),
            ]),
          );

          // Verify both usecases were called
          verify(() => mockGetCurrentLocationUsecase(NoParams())).called(1);
          verify(() => mockGetEventWithCoordinateUsecase(any())).called(1);
        },
      );

      test(
        'calls GetEventWithCoordinateUsecase with custom radius when provided',
        () async {
          // Arrange: Mock successful responses
          when(
            () => mockGetCurrentLocationUsecase(NoParams()),
          ).thenAnswer((_) async => const Right(mockUserLocation));
          when(
            () => mockGetEventWithCoordinateUsecase(any()),
          ).thenAnswer((_) async => const Right(mockEventModel));

          // Act: Add the event with custom radius
          radarBloc.add(
            const RadarEvent.getEventsWithCurrentLocation(radius: '50'),
          );

          // Wait for processing to complete by listening to the success state
          await expectLater(
            radarBloc.stream,
            emitsInOrder([
              const RadarState.dataLoaded(
                status: RadarStatus.getEventsWithCurrentLocationLoading,
              ),
              const RadarState.dataLoaded(
                status: RadarStatus.getEventsWithCurrentLocationSuccess,
                coordinateEventModel: mockEventModel,
              ),
            ]),
          );

          // Assert: Verify correct radius was used
          verify(
            () => mockGetEventWithCoordinateUsecase(
              GetEventWithCoordinateParams(
                latitude: mockUserLocation.latitude.toString(),
                longitude: mockUserLocation.longitude.toString(),
                radius: '50',
              ),
            ),
          ).called(1);
        },
      );
    });
  });
}
