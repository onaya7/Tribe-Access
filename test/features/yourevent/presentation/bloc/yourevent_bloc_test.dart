import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/user/yourevent/data/models/userevent_model.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/geteventdetails_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/getorderdetails_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/getordersummary_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/getuserevent_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/getusertickets_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/purchaseticket_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/saveevent_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/unsaveevent_usecase.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/updateordersummary_usecase.dart';
import 'package:tribe/features/user/yourevent/presentation/bloc/yourevent_bloc.dart';

// Mock classes
class MockGetUserEventUsecase extends Mock implements GetUserEventUsecase {}

class MockGetEventDetailsUsecase extends Mock implements GetEventDetailsUsecase {}

class MockSaveEventUsecase extends Mock implements SaveEventUsecase {}

class MockUnSaveEventUsecase extends Mock implements UnSaveEventUsecase {}

class MockGetOrderSummaryUsecase extends Mock implements GetOrderSummaryUsecase {}

class MockUpdateOrderSummaryUsecase extends Mock implements UpdateOrderSummaryUsecase {}

class MockPurchaseTicketUsecase extends Mock implements PurchaseTicketUsecase {}

class MockGetOrderDetailsUsecase extends Mock implements GetOrderDetailsUsecase {}

class MockGetUserTicketsUsecase extends Mock implements GetUserTicketsUsecase {}

void main() {
  late YoureventBloc youreventBloc;
  late MockGetUserEventUsecase mockGetUserEventUsecase;
  late MockGetEventDetailsUsecase mockGetEventDetailsUsecase;
  late MockSaveEventUsecase mockSaveEventUsecase;
  late MockUnSaveEventUsecase mockUnSaveEventUsecase;
  late MockGetOrderSummaryUsecase mockGetOrderSummaryUsecase;
  late MockUpdateOrderSummaryUsecase mockUpdateOrderSummaryUsecase;
  late MockPurchaseTicketUsecase mockPurchaseTicketUsecase;
  late MockGetOrderDetailsUsecase mockGetOrderDetailsUsecase;
  late MockGetUserTicketsUsecase mockGetUserTicketsUsecase;

  setUp(() {
    mockGetUserEventUsecase = MockGetUserEventUsecase();
    mockGetEventDetailsUsecase = MockGetEventDetailsUsecase();
    mockSaveEventUsecase = MockSaveEventUsecase();
    mockUnSaveEventUsecase = MockUnSaveEventUsecase();
    mockGetOrderSummaryUsecase = MockGetOrderSummaryUsecase();
    mockUpdateOrderSummaryUsecase = MockUpdateOrderSummaryUsecase();
    mockPurchaseTicketUsecase = MockPurchaseTicketUsecase();
    mockGetOrderDetailsUsecase = MockGetOrderDetailsUsecase();
    mockGetUserTicketsUsecase = MockGetUserTicketsUsecase();

    youreventBloc = YoureventBloc(
      getUserEventUsecase: mockGetUserEventUsecase,
      getEventDetailsUsecase: mockGetEventDetailsUsecase,
      saveEventUsecase: mockSaveEventUsecase,
      unSaveEventUsecase: mockUnSaveEventUsecase,
      getOrderSummaryUsecase: mockGetOrderSummaryUsecase,
      updateOrderSummaryUsecase: mockUpdateOrderSummaryUsecase,
      purchaseTicketUsecase: mockPurchaseTicketUsecase,
      getOrderDetailsUsecase: mockGetOrderDetailsUsecase,
      getUserTicketsUsecase: mockGetUserTicketsUsecase,
    );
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
          .thenAnswer((_) async => const Right([UserEventModel()]));

      // Act: Add the GetUserEvent to the BLoC
      youreventBloc.add(const GetUserEvent(status: 'active'));

      // Assert: Expect the correct sequence of states
      await expectLater(
        youreventBloc.stream,
        emitsInOrder([
          const YourEventState(status: YourEventStatus.getUserEventLoading),
          const YourEventState(status: YourEventStatus.getUserEventSuccess, userEventModel: [UserEventModel()]),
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

    test('emit [getEventDetailsLoading, getEventDetailsSuccess] when GetEventDetails is added', () async {
      // Arrange: Return a successful response
      when(() => mockGetEventDetailsUsecase(const GetEventDetailsParams(eventId: '1')))
          .thenAnswer((_) async => const Right(UserEventModel()));

      // Act: Add the GetEventDetails to the BLoC
      youreventBloc.add(const GetEventDetails(eventId: '1'));

      // Assert: Expect the correct sequence of states
      await expectLater(
        youreventBloc.stream,
        emitsInOrder([
          const YourEventState(status: YourEventStatus.getEventDetailsLoading),
          const YourEventState(status: YourEventStatus.getEventDetailsSuccess, eventDetails: UserEventModel()),
        ]),
      );
    });

    test('emit [getEventDetailsError] when GetEventDetails fails', () async {
      // Arrange: Simulate a failed response
      when(() => mockGetEventDetailsUsecase(const GetEventDetailsParams(eventId: '1')))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      // Act: Add the GetEventDetails to the BLoC
      youreventBloc.add(const GetEventDetails(eventId: '1'));

      // Assert: Expect the error state after loading state
      await expectLater(
        youreventBloc.stream,
        emitsInOrder([
          const YourEventState(status: YourEventStatus.getEventDetailsLoading),
          const YourEventState(status: YourEventStatus.getEventDetailsError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [saveEventLoading, saveEventSuccess] when SaveEvent is added', () async {
      // Arrange: Return a successful response
      when(() => mockSaveEventUsecase(const SaveEventParams(eventId: '1'))).thenAnswer((_) async => const Right(true));

      // Act: Add the SaveEvent to the BLoC
      youreventBloc.add(const SaveEvent(eventId: '1'));

      // Assert: Expect the correct sequence of states
      await expectLater(
        youreventBloc.stream,
        emitsInOrder([
          const YourEventState(status: YourEventStatus.saveEventLoading),
          const YourEventState(status: YourEventStatus.saveEventSuccess),
        ]),
      );
    });

    test('emit [saveEventError] when SaveEvent fails', () async {
      // Arrange: Simulate a failed response
      when(() => mockSaveEventUsecase(const SaveEventParams(eventId: '1')))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      // Act: Add the SaveEvent to the BLoC
      youreventBloc.add(const SaveEvent(eventId: '1'));

      // Assert: Expect the error state after loading state
      await expectLater(
        youreventBloc.stream,
        emitsInOrder([
          const YourEventState(status: YourEventStatus.saveEventLoading),
          const YourEventState(status: YourEventStatus.saveEventError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [unSaveEventLoading, unSaveEventSuccess] when UnSaveEvent is added', () async {
      // Arrange: Return a successful response
      when(() => mockUnSaveEventUsecase(const UnSaveEventParams(eventId: '1')))
          .thenAnswer((_) async => const Right(true));

      // Act: Add the UnSaveEvent to the BLoC
      youreventBloc.add(const UnSaveEvent(eventId: '1'));

      // Assert: Expect the correct sequence of states
      await expectLater(
        youreventBloc.stream,
        emitsInOrder([
          const YourEventState(status: YourEventStatus.unSaveEventLoading),
          const YourEventState(status: YourEventStatus.unSaveEventSuccess),
        ]),
      );
    });

    test('emit [unSaveEventError] when UnSaveEvent fails', () async {
      // Arrange: Simulate a failed response
      when(() => mockUnSaveEventUsecase(const UnSaveEventParams(eventId: '1')))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      // Act: Add the UnSaveEvent to the BLoC
      youreventBloc.add(const UnSaveEvent(eventId: '1'));

      // Assert: Expect the error state after loading state
      await expectLater(
        youreventBloc.stream,
        emitsInOrder([
          const YourEventState(status: YourEventStatus.unSaveEventLoading),
          const YourEventState(status: YourEventStatus.unSaveEventError, errorMessage: 'Server Failure'),
        ]),
      );
    });
  });
}
