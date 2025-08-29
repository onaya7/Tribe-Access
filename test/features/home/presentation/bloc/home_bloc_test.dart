import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
import 'package:tribe/features/user/home/data/models/notification_model.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventbyid_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventsbyfilter_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventwithdates_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventwithlimit_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventwithsearch_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventwithtag_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/getnotificationcount_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/getnotifications_usecase.dart';
import 'package:tribe/features/user/home/presentation/bloc/home_bloc.dart';

// Mock classes
class MockGetEventWithLimitUsecase extends Mock implements GetEventWithLimitUsecase {}

class MockGetEventWithDatesUsecase extends Mock implements GetEventWithDatesUsecase {}

class MockGetEventWithTagUsecase extends Mock implements GetEventWithTagUsecase {}

class MockGetEventWithSearchUsecase extends Mock implements GetEventWithSearchUsecase {}

class MockGetEventByIdUsecase extends Mock implements GetEventByIdUsecase {}

class MockGetNotificationsUsecase extends Mock implements GetNotificationsUsecase {}

class MockGetNotificationCountUsecase extends Mock implements GetNotificationCountUsecase {}

class MockGetEventsByFilterUsecase extends Mock implements GetEventsByFilterUsecase {}

void main() {
  late HomeBloc homeBloc;
  late MockGetEventWithLimitUsecase mockGetEventWithLimitUsecase;
  late MockGetEventWithDatesUsecase mockGetEventWithDatesUsecase;
  late MockGetEventWithTagUsecase mockGetEventWithTagUsecase;
  late MockGetEventWithSearchUsecase mockGetEventWithSearchUsecase;
  late MockGetEventByIdUsecase mockGetEventByIdUsecase;
  late MockGetNotificationsUsecase mockGetNotificationsUsecase;
  late MockGetNotificationCountUsecase mockGetNotificationCountUsecase;
  late MockGetEventsByFilterUsecase mockGetEventsByFilterUsecase;

  setUp(() {
    mockGetEventWithLimitUsecase = MockGetEventWithLimitUsecase();
    mockGetEventWithDatesUsecase = MockGetEventWithDatesUsecase();
    mockGetEventWithTagUsecase = MockGetEventWithTagUsecase();
    mockGetEventWithSearchUsecase = MockGetEventWithSearchUsecase();
    mockGetEventByIdUsecase = MockGetEventByIdUsecase();
    mockGetNotificationsUsecase = MockGetNotificationsUsecase();
    mockGetNotificationCountUsecase = MockGetNotificationCountUsecase();
    mockGetEventsByFilterUsecase = MockGetEventsByFilterUsecase();

    homeBloc = HomeBloc(
      getEventWithLimitUsecase: mockGetEventWithLimitUsecase,
      getEventWithDatesUsecase: mockGetEventWithDatesUsecase,
      getEventWithTagUsecase: mockGetEventWithTagUsecase,
      getEventWithSearchUsecase: mockGetEventWithSearchUsecase,
      getEventByIdUsecase: mockGetEventByIdUsecase,
      getNotificationsUsecase: mockGetNotificationsUsecase,
      getNotificationCountUsecase: mockGetNotificationCountUsecase,
      getEventsByFilterUsecase: mockGetEventsByFilterUsecase,
    );
  });

  tearDown(() {
    homeBloc.close();
  });

  group('HomeBloc full tests', () {
    test('initial state is correct', () {
      expect(homeBloc.state.status, HomeStatus.initial);
    });

    test('emit [getEventWithLimitLoading, getEventWithLimitSuccess] when GetEventWithLimitEvent is added', () async {
      when(
        () => mockGetEventWithLimitUsecase(const GetEventWithLimitParams(page: '1', limit: '10')),
      ).thenAnswer((_) async => const Right(EventModel()));

      homeBloc.add(const GetEventWithLimitEvent(page: '1', limit: '10'));

      await expectLater(
        homeBloc.stream,
        emitsInOrder([
          const HomeState(status: HomeStatus.getEventWithLimitLoading),
          const HomeState(status: HomeStatus.getEventWithLimitSuccess, exploreEventModel: EventModel()),
        ]),
      );
    });

    test('emit [getEventWithLimitError] when GetEventWithLimitEvent fails', () async {
      when(
        () => mockGetEventWithLimitUsecase(const GetEventWithLimitParams(page: '1', limit: '10')),
      ).thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      homeBloc.add(const GetEventWithLimitEvent(page: '1', limit: '10'));

      await expectLater(
        homeBloc.stream,
        emitsInOrder([
          const HomeState(status: HomeStatus.getEventWithLimitLoading),
          const HomeState(status: HomeStatus.getEventWithLimitError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [getEventWithDatesLoading, getEventWithDatesSuccess] when GetEventWithDatesEvent is added', () async {
      when(
        () => mockGetEventWithDatesUsecase(
          GetEventWithDatesParams(startDate: DateTime.parse('2023-01-01'), endDate: DateTime.parse('2023-12-31')),
        ),
      ).thenAnswer((_) async => const Right(EventModel()));

      homeBloc.add(
        GetEventWithDatesEvent(startDate: DateTime.parse('2023-01-01'), endDate: DateTime.parse('2023-12-31')),
      );

      await expectLater(
        homeBloc.stream,
        emitsInOrder([
          const HomeState(status: HomeStatus.getEventWithDatesLoading),
          const HomeState(status: HomeStatus.getEventWithDatesSuccess, happenNowEventModel: EventModel()),
        ]),
      );
    });

    // test('emit [getEventWithDatesError] when GetEventWithDatesEvent fails', () async {
    //   when(() => mockGetEventWithDatesUsecase(
    //           GetEventWithDatesParams(startDate: DateTime.now(), endDate: DateTime.now().add(const Duration(days: 1)))))
    //       .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

    //   homeBloc
    //       .add(GetEventWithDatesEvent(startDate: DateTime.now(), endDate: DateTime.now().add(const Duration(days: 1))));

    //   await expectLater(
    //     homeBloc.stream,
    //     emitsInOrder([
    //       const HomeState(status: HomeStatus.getEventWithDatesLoading),
    //       const HomeState(status: HomeStatus.getEventWithDatesError, errorMessage: 'Server Failure'),
    //     ]),
    //   );
    // });

    test('emit [getEventWithTagLoading, getEventWithTagSuccess] when GetEventWithTagEvent is added', () async {
      when(
        () => mockGetEventWithTagUsecase(const GetEventWithTagParams(tag: 'Music')),
      ).thenAnswer((_) async => const Right(EventModel()));

      homeBloc.add(const GetEventWithTagEvent(tag: 'Music'));

      await expectLater(
        homeBloc.stream,
        emitsInOrder([
          const HomeState(status: HomeStatus.getEventWithTagLoading),
          const HomeState(status: HomeStatus.getEventWithTagSuccess, tagsEventModel: EventModel()),
        ]),
      );
    });

    test('emit [getEventWithTagError] when GetEventWithTagEvent fails', () async {
      when(
        () => mockGetEventWithTagUsecase(const GetEventWithTagParams(tag: 'Music')),
      ).thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      homeBloc.add(const GetEventWithTagEvent(tag: 'Music'));

      await expectLater(
        homeBloc.stream,
        emitsInOrder([
          const HomeState(status: HomeStatus.getEventWithTagLoading),
          const HomeState(status: HomeStatus.getEventWithTagError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [getEventWithSearchLoading, getEventWithSearchSuccess] when GetEventWithSearchEvent is added', () async {
      when(
        () => mockGetEventWithSearchUsecase(const GetEventWithSearchParams(search: 'Concert', page: '1', limit: '10')),
      ).thenAnswer((_) async => const Right(EventModel()));

      homeBloc.add(const GetEventWithSearchEvent(search: 'Concert', page: '1', limit: '10'));

      await expectLater(
        homeBloc.stream,
        emitsInOrder([
          const HomeState(status: HomeStatus.getEventWithSearchLoading),
          const HomeState(status: HomeStatus.getEventWithSearchSuccess, searchModel: EventModel()),
        ]),
      );
    });

    test('emit [getEventWithSearchError] when GetEventWithSearchEvent fails', () async {
      when(
        () => mockGetEventWithSearchUsecase(const GetEventWithSearchParams(search: 'Concert', page: '1', limit: '10')),
      ).thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      homeBloc.add(const GetEventWithSearchEvent(search: 'Concert', page: '1', limit: '10'));

      await expectLater(
        homeBloc.stream,
        emitsInOrder([
          const HomeState(status: HomeStatus.getEventWithSearchLoading),
          const HomeState(status: HomeStatus.getEventWithSearchError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [getEventByIdLoading, getEventByIdSuccess] when GetEventByIdEvent is added', () async {
      when(
        () => mockGetEventByIdUsecase(const GetEventByIdParams(id: '1')),
      ).thenAnswer((_) async => const Right(Event()));

      homeBloc.add(const GetEventByIdEvent(id: '1'));

      await expectLater(
        homeBloc.stream,
        emitsInOrder([
          const HomeState(status: HomeStatus.getEventByIdLoading),
          const HomeState(status: HomeStatus.getEventByIdSuccess, event: Event()),
        ]),
      );
    });

    test('emit [getEventByIdError] when GetEventByIdEvent fails', () async {
      when(
        () => mockGetEventByIdUsecase(const GetEventByIdParams(id: '1')),
      ).thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      homeBloc.add(const GetEventByIdEvent(id: '1'));

      await expectLater(
        homeBloc.stream,
        emitsInOrder([
          const HomeState(status: HomeStatus.getEventByIdLoading),
          const HomeState(status: HomeStatus.getEventByIdError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [getNotificationsLoading, getNotificationsSuccess] when GetNotificationsEvent is added', () async {
      when(
        () => mockGetNotificationsUsecase(const GetNotificationsParams(page: 1)),
      ).thenAnswer((_) async => const Right(NotificationData()));

      homeBloc.add(const GetNotificationsEvent(page: 1));

      await expectLater(
        homeBloc.stream,
        emitsInOrder([
          const HomeState(status: HomeStatus.getNotificationsLoading),
          const HomeState(status: HomeStatus.getNotificationsSuccess, notifications: NotificationData()),
        ]),
      );
    });

    test('emit [getNotificationsError] when GetNotificationsEvent fails', () async {
      when(
        () => mockGetNotificationsUsecase(const GetNotificationsParams(page: 1)),
      ).thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      homeBloc.add(const GetNotificationsEvent(page: 1));

      await expectLater(
        homeBloc.stream,
        emitsInOrder([
          const HomeState(status: HomeStatus.getNotificationsLoading),
          const HomeState(status: HomeStatus.getNotificationsError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test(
      'emit [getNotificationCountLoading, getNotificationCountSuccess] when GetNotificationCountEvent is added',
      () async {
        when(() => mockGetNotificationCountUsecase(NoParams())).thenAnswer((_) async => const Right(5));

        homeBloc.add(const GetNotificationCountEvent());

        await expectLater(
          homeBloc.stream,
          emitsInOrder([
            const HomeState(status: HomeStatus.getNotificationCountLoading),
            const HomeState(status: HomeStatus.getNotificationCountSuccess, notificationCount: 5),
          ]),
        );
      },
    );

    test('emit [getNotificationCountError] when GetNotificationCountEvent fails', () async {
      when(
        () => mockGetNotificationCountUsecase(NoParams()),
      ).thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      homeBloc.add(const GetNotificationCountEvent());

      await expectLater(
        homeBloc.stream,
        emitsInOrder([
          const HomeState(status: HomeStatus.getNotificationCountLoading),
          const HomeState(status: HomeStatus.getNotificationCountError, errorMessage: 'Server Failure'),
        ]),
      );
    });
  });
}
