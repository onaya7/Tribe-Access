import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/yourevent/data/datasources/yourevent_remote_datasource.dart';
import 'package:tribe/features/yourevent/domain/repositories/yourevent_repository.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: YourEventRepository)
class YourEventRepositoryImpl implements YourEventRepository {
  const YourEventRepositoryImpl({
    required this.datasource,
    required this.localDataStorage,
  });
  final YourEventRemoteDatasource datasource;

  final LocalDataStorage localDataStorage;

  @override
  Future<Either<Failure, List<Event>>> getUserEvent({
    required String status,
  }) {
    return EitherSafeRunner()<List<Event>>(
      safeCallback: () async {
        final result = await datasource.getUserEvent(
          status: status,
        );
        return result;
      },
    );
  }
}
