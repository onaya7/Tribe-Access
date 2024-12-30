import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/yourevent/domain/usecases/getuserevent_usecase.dart';
import 'package:tribe/features/yourevent/presentation/bloc/yourevent_bloc.dart';

// Mock classes
class MockGetUserEventUsecase extends Mock implements GetUserEventUsecase {}

void main() {
  late YoureventBloc youreventBloc;
  late MockGetUserEventUsecase mockGetUserEventUsecase;

  setUp(() {
    mockGetUserEventUsecase = MockGetUserEventUsecase();
    youreventBloc = YoureventBloc(getUserEventUsecase: mockGetUserEventUsecase);
  });

  tearDown(() {
    youreventBloc.close();
  });

  group('YoureventBloc full tests', () {
    test('initial state is correct', () {
      expect(youreventBloc.state.status, YourEventStatus.initial);
    });

    test('emit [getUserEventLoading, getUserEventSuccess] when GetUserEvent is added', () async {
      // Arrange: Return a successful response
      when(() => mockGetUserEventUsecase(const GetUserEventParams(status: 'active')))
          .thenAnswer((_) async => const Right([Event()]));

      // Act: Add the GetUserEvent to the BLoC
      youreventBloc.add(const GetUserEvent(status: 'active'));

      // Assert: Expect the correct sequence of states
      await expectLater(
        youreventBloc.stream,
        emitsInOrder([
          const YourEventState(status: YourEventStatus.getUserEventLoading),
          const YourEventState(status: YourEventStatus.getUserEventSuccess, userEventModel: [Event()]),
        ]),
      );
    });

    test('emit [getUserEventError] when GetUserEvent fails', () async {
      // Arrange: Simulate a failed response
      when(() => mockGetUserEventUsecase(const GetUserEventParams(status: 'active')))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      // Act: Add the GetUserEvent to the BLoC
      youreventBloc.add(const GetUserEvent(status: 'active'));

      // Assert: Expect the error state after loading state
      await expectLater(
        youreventBloc.stream,
        emitsInOrder([
          const YourEventState(status: YourEventStatus.getUserEventLoading),
          const YourEventState(status: YourEventStatus.getUserEventError, errorMessage: 'Server Failure'),
        ]),
      );
    });
  });
}
