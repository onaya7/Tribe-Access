import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/radar/domain/usecases/geteventbyid_usecase.dart';
import 'package:tribe/features/radar/domain/usecases/geteventwithcoordinate_usecase.dart';
import 'package:tribe/features/radar/presentation/bloc/radar_bloc.dart';

// Mock classes
class MockGetEventWithCoordinateUsecase extends Mock implements GetEventWithCoordinateUsecase {}

class MockGetEventByIdUsecase extends Mock implements GetEventByIdUsecase {}

void main() {
  late RadarBloc radarBloc;
  late MockGetEventWithCoordinateUsecase mockGetEventWithCoordinateUsecase;
  late MockGetEventByIdUsecase mockGetEventByIdUsecase;

  setUp(() {
    mockGetEventWithCoordinateUsecase = MockGetEventWithCoordinateUsecase();
    mockGetEventByIdUsecase = MockGetEventByIdUsecase();

    radarBloc = RadarBloc(
      getEventWithCoordinateUsecase: mockGetEventWithCoordinateUsecase,
      getEventByIdUsecase: mockGetEventByIdUsecase,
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
      when(() => mockGetEventWithCoordinateUsecase(
              const GetEventWithCoordinateParams(longitude: '3.12', latitude: '4.3', radius: '18.0')))
          .thenAnswer((_) async => const Right(EventModel()));

      // Act: Add the event to the BLoC
      radarBloc.add(const GetEventWithCoordinateEvent(longitude: '3.12', latitude: '4.3', radius: '18.0'));

      // Assert: Expect the correct sequence of states
      await expectLater(
        radarBloc.stream,
        emitsInOrder([
          const RadarState(status: RadarStatus.getEventWithCoordinatesLoading),
          const RadarState(status: RadarStatus.getEventWithCoordinatesSuccess, coordinateEventModel: EventModel()),
        ]),
      );
    });

    test('emit [getEventWithCoordinatesError] when GetEventWithCoordinateEvent fails', () async {
      // Arrange: Simulate a failed response
      when(() => mockGetEventWithCoordinateUsecase(
              const GetEventWithCoordinateParams(longitude: '3.12', latitude: '4.3', radius: '18.0')))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      // Act: Add the event to the BLoC
      radarBloc.add(const GetEventWithCoordinateEvent(longitude: '3.12', latitude: '4.3', radius: '18.0'));

      // Assert: Expect the error state after loading state
      await expectLater(
        radarBloc.stream,
        emitsInOrder([
          const RadarState(status: RadarStatus.getEventWithCoordinatesLoading),
          const RadarState(status: RadarStatus.getEventWithCoordinatesError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [getEventByIdLoading, getEventByIdSuccess] when GetEventByIdEvent is added', () async {
      // Arrange: Mock the use case to return a successful response
      when(() => mockGetEventByIdUsecase(const GetEventByIdParams(id: '1')))
          .thenAnswer((_) async => const Right(Event()));

      // Act: Add the event to the BLoC
      radarBloc.add(const GetEventByIdEvent(id: '1'));

      // Assert: Expect the correct sequence of states
      await expectLater(
        radarBloc.stream,
        emitsInOrder([
          const RadarState(status: RadarStatus.getEventByIdLoading),
          const RadarState(status: RadarStatus.getEventByIdSuccess, event: Event()),
        ]),
      );
    });

    test('emit [getEventByIdError] when GetEventByIdEvent fails', () async {
      // Arrange: Simulate a failed response
      when(() => mockGetEventByIdUsecase(const GetEventByIdParams(id: '1')))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      // Act: Add the event to the BLoC
      radarBloc.add(const GetEventByIdEvent(id: '1'));

      // Assert: Expect the error state after loading state
      await expectLater(
        radarBloc.stream,
        emitsInOrder([
          const RadarState(status: RadarStatus.getEventByIdLoading),
          const RadarState(status: RadarStatus.getEventByIdError, errorMessage: 'Server Failure'),
        ]),
      );
    });
  });
}
