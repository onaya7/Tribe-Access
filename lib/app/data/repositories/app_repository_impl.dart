import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/app/domain/repositories/app_repository.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/local_data/model/devicedetails_model.dart';
import 'package:tribe/core/services/device_details_service/device_details_service.dart';
import 'package:tribe/core/services/firebase/messaging/firebasemessaging_service.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: AppRepository)
class AppRepositoryImpl implements AppRepository {
  const AppRepositoryImpl({
    required this.localDataStorage,
    required this.deviceDetailsService,
    required this.firebaseMessagingService,
  });

  final LocalDataStorage localDataStorage;
  final DeviceDetailsService deviceDetailsService;
  final FirebaseMessagingService firebaseMessagingService;

  @override
  Future<Either<Failure, bool>> saveDeviceData() {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        // Run device details and Firebase token fetch in parallel
        final futures = await Future.wait([
          deviceDetailsService.fetchDeviceDetails(),
          firebaseMessagingService.getToken(),
        ]);

        final details = futures[0]! as DeviceDetailsModel;
        final deviceToken = futures[1] as String?;

        final updatedDetails = details.copyWith(notificationToken: deviceToken);
        await localDataStorage.setDeviceDetails(value: updatedDetails);
        return true;
      },
    );
  }
}
