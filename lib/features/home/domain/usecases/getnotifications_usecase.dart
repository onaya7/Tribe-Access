import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/home/data/models/notification_model.dart';
import 'package:tribe/features/home/domain/repositories/home_repository.dart';

@lazySingleton
class GetNotificationsUsecase extends UseCase<List<NotificationModel>, NoParams> {
  GetNotificationsUsecase({
    required this.repository,
  });
  final HomeRepository repository;

  @override
  Future<Either<Failure, List<NotificationModel>>> call(NoParams params) {
    return repository.getNotifications();
  }
}
