import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/home/data/models/notification_model.dart';
import 'package:tribe/features/home/domain/repositories/home_repository.dart';

class GetNotificationsParams extends Equatable {
  const GetNotificationsParams({
    required this.page,
  });
  final int page;

  @override
  List<Object> get props => [page];
}

@lazySingleton
class GetNotificationsUsecase extends UseCase<NotificationData, GetNotificationsParams> {
  GetNotificationsUsecase({
    required this.repository,
  });
  final HomeRepository repository;

  @override
  Future<Either<Failure, NotificationData>> call(GetNotificationsParams params) {
    return repository.getNotifications(page: params.page);
  }
}
