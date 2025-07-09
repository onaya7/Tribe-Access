import 'package:dartz/dartz.dart';
import 'package:flutternativedata/flutternativedata.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/app/domain/repositories/app_repository.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/local_data/model/devicedetails_model.dart';
import 'package:tribe/core/services/firebase/messaging/firebasemessaging_service.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: AppRepository)
class AppRepositoryImpl implements AppRepository {
  const AppRepositoryImpl({
    required this.localDataStorage,
    required this.flutternativedata,
    required this.firebaseMessagingService,
  });

  final LocalDataStorage localDataStorage;
  final Flutternativedata flutternativedata;
  final FirebaseMessagingService firebaseMessagingService;

  @override
  Future<Either<Failure, bool>> saveDeviceData() {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final fnDeviceInfo = await flutternativedata.getDeviceInfo();
        final fnPackageInfo = await flutternativedata.getPackageInfo();
        final deviceToken = await firebaseMessagingService.getToken();

        final details = DeviceDetailsModel(
          osVersion: fnDeviceInfo!.systemVersion,
          deviceName: fnDeviceInfo.deviceName,
          deviceType: fnDeviceInfo.deviceModel,
          versionCode: fnPackageInfo!.versionCode,
          notificationToken: deviceToken,
          phoneId: fnDeviceInfo.deviceID,
          buildNumber: fnPackageInfo.versionName,
        );
        await localDataStorage.setDeviceDetails(value: details);
        return true;
      },
    );
  }
}
