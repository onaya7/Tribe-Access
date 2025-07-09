// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:app_links/app_links.dart' as _i327;
import 'package:dio/dio.dart' as _i361;
import 'package:dio_http_cache_fix/dio_http_cache.dart' as _i633;
import 'package:flutternativedata/flutternativedata.dart' as _i855;
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:hive_flutter/hive_flutter.dart' as _i986;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker/internet_connection_checker.dart'
    as _i973;
import 'package:sign_in_with_apple/sign_in_with_apple.dart' as _i264;
import 'package:tribe/app/data/repositories/app_repository_impl.dart' as _i176;
import 'package:tribe/app/domain/repositories/app_repository.dart' as _i652;
import 'package:tribe/app/domain/usecases/savedevicedata_usecase.dart' as _i574;
import 'package:tribe/app/presentation/bloc/app_bloc.dart' as _i914;
import 'package:tribe/core/injections/register_module.dart' as _i561;
import 'package:tribe/core/local_data/local_data_storage.dart' as _i903;
import 'package:tribe/core/network_info/network_info.dart' as _i749;
import 'package:tribe/core/services/deeplink/deeplink_service.dart' as _i628;
import 'package:tribe/core/services/firebase/analytics/firebaseanalytics_service.dart'
    as _i594;
import 'package:tribe/core/services/firebase/messaging/firebasemessaging_service.dart'
    as _i966;
import 'package:tribe/core/services/force_update_service/cubit/force_update_cubit.dart'
    as _i1036;
import 'package:tribe/core/services/force_update_service/tribe_remote_config_service.dart'
    as _i581;
import 'package:tribe/core/services/localnotification/localnotification_service.dart'
    as _i826;
import 'package:tribe/core/services/location/location_service.dart' as _i247;
import 'package:tribe/core/services/push/pushnotification_service.dart' as _i2;
import 'package:tribe/features/auth/data/datasources/auth_local_datasource.dart'
    as _i634;
import 'package:tribe/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i707;
import 'package:tribe/features/auth/data/repositories/auth_repository_impl.dart'
    as _i260;
import 'package:tribe/features/auth/domain/repositories/auth_repository.dart'
    as _i133;
import 'package:tribe/features/auth/domain/usecases/appleauth_usecase.dart'
    as _i719;
import 'package:tribe/features/auth/domain/usecases/googleauth_usecase.dart'
    as _i441;
import 'package:tribe/features/auth/domain/usecases/logout_usecase.dart'
    as _i341;
import 'package:tribe/features/auth/domain/usecases/register_usecase.dart'
    as _i768;
import 'package:tribe/features/auth/domain/usecases/updateuser_usecase.dart'
    as _i664;
import 'package:tribe/features/auth/domain/usecases/updateuserphone_usecase.dart'
    as _i533;
import 'package:tribe/features/auth/domain/usecases/verifyemail_usecase.dart'
    as _i404;
import 'package:tribe/features/auth/domain/usecases/verifyphone_usecase.dart'
    as _i98;
import 'package:tribe/features/auth/presentation/bloc/auth_bloc.dart' as _i581;
import 'package:tribe/features/home/data/datasources/home_remote_datasource.dart'
    as _i274;
import 'package:tribe/features/home/data/repositories/home_repository_impl.dart'
    as _i458;
import 'package:tribe/features/home/domain/repositories/home_repository.dart'
    as _i698;
import 'package:tribe/features/home/domain/usecases/geteventbyid_usecase.dart'
    as _i358;
import 'package:tribe/features/home/domain/usecases/geteventwithdates_usecase.dart'
    as _i580;
import 'package:tribe/features/home/domain/usecases/geteventwithlimit_usecase.dart'
    as _i36;
import 'package:tribe/features/home/domain/usecases/geteventwithsearch_usecase.dart'
    as _i140;
import 'package:tribe/features/home/domain/usecases/geteventwithtag_usecase.dart'
    as _i314;
import 'package:tribe/features/home/domain/usecases/getnotificationcount_usecase.dart'
    as _i961;
import 'package:tribe/features/home/domain/usecases/getnotifications_usecase.dart'
    as _i884;
import 'package:tribe/features/home/presentation/bloc/home_bloc.dart' as _i409;
import 'package:tribe/features/profile/data/datasources/profile_remote_datasource.dart'
    as _i66;
import 'package:tribe/features/profile/data/repositories/profile_repository_impl.dart'
    as _i966;
import 'package:tribe/features/profile/domain/repositories/profile_repository.dart'
    as _i644;
import 'package:tribe/features/profile/domain/usecases/deletephoto_usecase.dart'
    as _i914;
import 'package:tribe/features/profile/domain/usecases/deleteuser_usecase.dart'
    as _i116;
import 'package:tribe/features/profile/domain/usecases/getuser_usecase.dart'
    as _i803;
import 'package:tribe/features/profile/domain/usecases/updatelanguagepreference_usecase.dart'
    as _i618;
import 'package:tribe/features/profile/domain/usecases/updatenotificationpreference_usecase.dart'
    as _i483;
import 'package:tribe/features/profile/domain/usecases/updateshareprivatedata_usecase.dart'
    as _i701;
import 'package:tribe/features/profile/domain/usecases/updateuseremail_usecase.dart'
    as _i203;
import 'package:tribe/features/profile/domain/usecases/updateuserinterests_usecase.dart'
    as _i169;
import 'package:tribe/features/profile/domain/usecases/updateuserphone_usecase.dart'
    as _i959;
import 'package:tribe/features/profile/domain/usecases/updateuserphoto_usecase.dart'
    as _i1057;
import 'package:tribe/features/profile/domain/usecases/updateuserprofile_usecase.dart'
    as _i604;
import 'package:tribe/features/profile/domain/usecases/verifyuseremail_usecase.dart'
    as _i935;
import 'package:tribe/features/profile/domain/usecases/verifyuserphone_usecase.dart'
    as _i678;
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart'
    as _i46;
import 'package:tribe/features/radar/data/datasources/radar_remote_datasource.dart'
    as _i819;
import 'package:tribe/features/radar/data/repositories/radar_repository_impl.dart'
    as _i711;
import 'package:tribe/features/radar/domain/repositories/radar_repository.dart'
    as _i1062;
import 'package:tribe/features/radar/domain/usecases/geteventbyid_usecase.dart'
    as _i591;
import 'package:tribe/features/radar/domain/usecases/geteventwithcoordinate_usecase.dart'
    as _i1012;
import 'package:tribe/features/radar/presentation/bloc/radar_bloc.dart'
    as _i421;
import 'package:tribe/features/yourevent/data/datasources/yourevent_remote_datasource.dart'
    as _i483;
import 'package:tribe/features/yourevent/data/repositories/yourevent_repository_impl.dart'
    as _i1036;
import 'package:tribe/features/yourevent/domain/repositories/yourevent_repository.dart'
    as _i796;
import 'package:tribe/features/yourevent/domain/usecases/geteventdetails_usecase.dart'
    as _i172;
import 'package:tribe/features/yourevent/domain/usecases/getorderdetails_usecase.dart'
    as _i1030;
import 'package:tribe/features/yourevent/domain/usecases/getordersummary_usecase.dart'
    as _i876;
import 'package:tribe/features/yourevent/domain/usecases/getuserevent_usecase.dart'
    as _i103;
import 'package:tribe/features/yourevent/domain/usecases/getusertickets_usecase.dart'
    as _i552;
import 'package:tribe/features/yourevent/domain/usecases/purchaseticket_usecase.dart'
    as _i762;
import 'package:tribe/features/yourevent/domain/usecases/saveevent_usecase.dart'
    as _i312;
import 'package:tribe/features/yourevent/domain/usecases/unsaveevent_usecase.dart'
    as _i764;
import 'package:tribe/features/yourevent/domain/usecases/updateordersummary_usecase.dart'
    as _i127;
import 'package:tribe/features/yourevent/presentation/bloc/yourevent_bloc.dart'
    as _i828;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt init(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(
    getIt,
    environment,
    environmentFilter,
  );
  final registerModule = _$RegisterModule();
  gh.factory<_i986.Box<dynamic>>(() => registerModule.box);
  gh.factory<_i973.InternetConnectionChecker>(
      () => registerModule.internetConnectionChecker);
  gh.factory<_i633.DioCacheManager>(() => registerModule.dioCacheManager);
  gh.factory<_i361.Dio>(() => registerModule.dio);
  gh.factory<_i855.Flutternativedata>(() => registerModule.flutternativedata);
  gh.factory<_i116.GoogleSignIn>(() => registerModule.googleSignIn);
  gh.factory<_i264.SignInWithApple>(() => registerModule.appleSignIn);
  gh.factory<_i327.AppLinks>(() => registerModule.appLinks);
  gh.lazySingleton<_i581.TribeFirebaseRemoteConfig>(
      () => _i581.TribeFirebaseRemoteConfig());
  gh.lazySingleton<_i826.LocalNotificationServices>(
      () => _i826.LocalNotificationServices());
  gh.lazySingleton<_i247.LocationService>(() => _i247.LocationService());
  gh.lazySingleton<_i2.PushNotificationService>(
      () => _i2.PushNotificationService());
  gh.lazySingleton<_i966.FirebaseMessagingService>(
      () => _i966.FirebaseMessagingService());
  gh.lazySingleton<_i594.FirebaseAnalyticsService>(
      () => _i594.FirebaseAnalyticsService());
  gh.lazySingleton<_i628.DeepLinkService>(() => _i628.DeepLinkService());
  gh.lazySingleton<_i749.NetworkInfo>(
      () => _i749.NetworkInfoImpl(gh<_i973.InternetConnectionChecker>()));
  gh.lazySingleton<_i903.LocalDataStorage>(
      () => _i903.LocalDataStorageImpl(gh<_i986.Box<dynamic>>()));
  gh.lazySingleton<_i1036.ForceUpdateCubit>(
      () => _i1036.ForceUpdateCubit(gh<_i581.TribeFirebaseRemoteConfig>()));
  gh.lazySingleton<_i819.RadarRemoteDatasource>(
      () => _i819.RadarRemoteDatasourceImpl(
            networkInfo: gh<_i749.NetworkInfo>(),
            localDataStorage: gh<_i903.LocalDataStorage>(),
            dio: gh<_i361.Dio>(),
            locationService: gh<_i247.LocationService>(),
          ));
  gh.lazySingleton<_i652.AppRepository>(() => _i176.AppRepositoryImpl(
        localDataStorage: gh<_i903.LocalDataStorage>(),
        flutternativedata: gh<_i855.Flutternativedata>(),
        firebaseMessagingService: gh<_i966.FirebaseMessagingService>(),
      ));
  gh.lazySingleton<_i66.ProfileRemoteDatasource>(
      () => _i66.ProfileRemoteDatasourceImpl(
            networkInfo: gh<_i749.NetworkInfo>(),
            localDataStorage: gh<_i903.LocalDataStorage>(),
            dio: gh<_i361.Dio>(),
            firebaseMessagingService: gh<_i966.FirebaseMessagingService>(),
          ));
  gh.lazySingleton<_i634.AuthLocalDataSource>(
      () => _i634.AuthLocalDataSourceImpl(gh<_i986.Box<dynamic>>()));
  gh.lazySingleton<_i707.AuthRemoteDatasource>(
      () => _i707.AuthRemoteDatasourceImpl(
            networkInfo: gh<_i749.NetworkInfo>(),
            localDataStorage: gh<_i903.LocalDataStorage>(),
            dio: gh<_i361.Dio>(),
            googleSignIn: gh<_i116.GoogleSignIn>(),
            appleSignIn: gh<_i264.SignInWithApple>(),
            firebaseMessagingService: gh<_i966.FirebaseMessagingService>(),
            locationService: gh<_i247.LocationService>(),
          ));
  gh.lazySingleton<_i274.HomeRemoteDatasource>(
      () => _i274.HomeRemoteDatasourceImpl(
            networkInfo: gh<_i749.NetworkInfo>(),
            localDataStorage: gh<_i903.LocalDataStorage>(),
            dio: gh<_i361.Dio>(),
          ));
  gh.lazySingleton<_i483.YourEventRemoteDatasource>(
      () => _i483.YourEventRemoteDatasourceImpl(
            networkInfo: gh<_i749.NetworkInfo>(),
            localDataStorage: gh<_i903.LocalDataStorage>(),
            dio: gh<_i361.Dio>(),
          ));
  gh.lazySingleton<_i574.SaveDeviceUsecase>(
      () => _i574.SaveDeviceUsecase(repository: gh<_i652.AppRepository>()));
  gh.lazySingleton<_i1062.RadarRepository>(() => _i711.RadarRepositoryImpl(
        datasource: gh<_i819.RadarRemoteDatasource>(),
        localDataStorage: gh<_i903.LocalDataStorage>(),
      ));
  gh.lazySingleton<_i796.YourEventRepository>(
      () => _i1036.YourEventRepositoryImpl(
            datasource: gh<_i483.YourEventRemoteDatasource>(),
            localDataStorage: gh<_i903.LocalDataStorage>(),
          ));
  gh.lazySingleton<_i698.HomeRepository>(() => _i458.HomeRepositoryImpl(
        datasource: gh<_i274.HomeRemoteDatasource>(),
        localDataStorage: gh<_i903.LocalDataStorage>(),
      ));
  gh.lazySingleton<_i312.SaveEventUsecase>(() =>
      _i312.SaveEventUsecase(repository: gh<_i796.YourEventRepository>()));
  gh.lazySingleton<_i127.UpdateOrderSummaryUsecase>(() =>
      _i127.UpdateOrderSummaryUsecase(
          repository: gh<_i796.YourEventRepository>()));
  gh.lazySingleton<_i762.PurchaseTicketUsecase>(() =>
      _i762.PurchaseTicketUsecase(repository: gh<_i796.YourEventRepository>()));
  gh.lazySingleton<_i764.UnSaveEventUsecase>(() =>
      _i764.UnSaveEventUsecase(repository: gh<_i796.YourEventRepository>()));
  gh.lazySingleton<_i103.GetUserEventUsecase>(() =>
      _i103.GetUserEventUsecase(repository: gh<_i796.YourEventRepository>()));
  gh.lazySingleton<_i876.GetOrderSummaryUsecase>(() =>
      _i876.GetOrderSummaryUsecase(
          repository: gh<_i796.YourEventRepository>()));
  gh.lazySingleton<_i172.GetEventDetailsUsecase>(() =>
      _i172.GetEventDetailsUsecase(
          repository: gh<_i796.YourEventRepository>()));
  gh.lazySingleton<_i552.GetUserTicketsUsecase>(() =>
      _i552.GetUserTicketsUsecase(repository: gh<_i796.YourEventRepository>()));
  gh.lazySingleton<_i1030.GetOrderDetailsUsecase>(() =>
      _i1030.GetOrderDetailsUsecase(
          repository: gh<_i796.YourEventRepository>()));
  gh.lazySingleton<_i358.GetEventByIdUsecase>(
      () => _i358.GetEventByIdUsecase(repository: gh<_i698.HomeRepository>()));
  gh.lazySingleton<_i36.GetEventWithLimitUsecase>(() =>
      _i36.GetEventWithLimitUsecase(repository: gh<_i698.HomeRepository>()));
  gh.lazySingleton<_i140.GetEventWithSearchUsecase>(() =>
      _i140.GetEventWithSearchUsecase(repository: gh<_i698.HomeRepository>()));
  gh.lazySingleton<_i314.GetEventWithTagUsecase>(() =>
      _i314.GetEventWithTagUsecase(repository: gh<_i698.HomeRepository>()));
  gh.lazySingleton<_i884.GetNotificationsUsecase>(() =>
      _i884.GetNotificationsUsecase(repository: gh<_i698.HomeRepository>()));
  gh.lazySingleton<_i580.GetEventWithDatesUsecase>(() =>
      _i580.GetEventWithDatesUsecase(repository: gh<_i698.HomeRepository>()));
  gh.lazySingleton<_i961.GetNotificationCountUsecase>(() =>
      _i961.GetNotificationCountUsecase(
          repository: gh<_i698.HomeRepository>()));
  gh.lazySingleton<_i644.ProfileRepository>(() => _i966.ProfileRepositoryImpl(
        datasource: gh<_i66.ProfileRemoteDatasource>(),
        localDataStorage: gh<_i903.LocalDataStorage>(),
      ));
  gh.lazySingleton<_i591.GetEventByIdUsecase>(() =>
      _i591.GetEventByIdUsecase(repository: gh<_i1062.RadarRepository>()));
  gh.lazySingleton<_i1012.GetEventWithCoordinateUsecase>(() =>
      _i1012.GetEventWithCoordinateUsecase(
          repository: gh<_i1062.RadarRepository>()));
  gh.lazySingleton<_i914.AppBloc>(
      () => _i914.AppBloc(saveDeviceUsecase: gh<_i574.SaveDeviceUsecase>()));
  gh.lazySingleton<_i678.VerifyUserPhoneUsecase>(() =>
      _i678.VerifyUserPhoneUsecase(repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i935.VerifyUserEmailUsecase>(() =>
      _i935.VerifyUserEmailUsecase(repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i1057.UpdateUserPhotoUsecase>(() =>
      _i1057.UpdateUserPhotoUsecase(repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i604.UpdateUserProfileUsecase>(() =>
      _i604.UpdateUserProfileUsecase(
          repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i914.DeletePhotoUsecase>(() =>
      _i914.DeletePhotoUsecase(repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i116.DeleteUserUsecase>(
      () => _i116.DeleteUserUsecase(repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i701.UpdateSharePrivateDataUsecase>(() =>
      _i701.UpdateSharePrivateDataUsecase(
          repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i618.UpdateLanguagePreferenceUsecase>(() =>
      _i618.UpdateLanguagePreferenceUsecase(
          repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i803.GetUserUsecase>(
      () => _i803.GetUserUsecase(repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i169.UpdateUserInterestsUsecase>(() =>
      _i169.UpdateUserInterestsUsecase(
          repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i203.UpdateUserEmailUsecase>(() =>
      _i203.UpdateUserEmailUsecase(repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i959.UpdateUserPhoneUsecase>(() =>
      _i959.UpdateUserPhoneUsecase(repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i483.UpdateNotificationPreferenceUsecase>(() =>
      _i483.UpdateNotificationPreferenceUsecase(
          repository: gh<_i644.ProfileRepository>()));
  gh.lazySingleton<_i409.HomeBloc>(() => _i409.HomeBloc(
        getEventWithLimitUsecase: gh<_i36.GetEventWithLimitUsecase>(),
        getEventWithDatesUsecase: gh<_i580.GetEventWithDatesUsecase>(),
        getEventWithTagUsecase: gh<_i314.GetEventWithTagUsecase>(),
        getEventWithSearchUsecase: gh<_i140.GetEventWithSearchUsecase>(),
        getEventByIdUsecase: gh<_i358.GetEventByIdUsecase>(),
        getNotificationsUsecase: gh<_i884.GetNotificationsUsecase>(),
        getNotificationCountUsecase: gh<_i961.GetNotificationCountUsecase>(),
      ));
  gh.lazySingleton<_i133.AuthRepository>(() => _i260.AuthRepositoryImpl(
        datasource: gh<_i707.AuthRemoteDatasource>(),
        localDataStorage: gh<_i903.LocalDataStorage>(),
      ));
  gh.lazySingleton<_i421.RadarBloc>(() => _i421.RadarBloc(
        getEventWithCoordinateUsecase:
            gh<_i1012.GetEventWithCoordinateUsecase>(),
        getEventByIdUsecase: gh<_i591.GetEventByIdUsecase>(),
      ));
  gh.lazySingleton<_i98.VerifyphoneUsecase>(
      () => _i98.VerifyphoneUsecase(repository: gh<_i133.AuthRepository>()));
  gh.lazySingleton<_i768.RegisterUsecase>(
      () => _i768.RegisterUsecase(repository: gh<_i133.AuthRepository>()));
  gh.lazySingleton<_i404.VerifyemailUsecase>(
      () => _i404.VerifyemailUsecase(repository: gh<_i133.AuthRepository>()));
  gh.lazySingleton<_i341.LogoutUsecase>(
      () => _i341.LogoutUsecase(repository: gh<_i133.AuthRepository>()));
  gh.lazySingleton<_i719.AppleAuthUsecase>(
      () => _i719.AppleAuthUsecase(repository: gh<_i133.AuthRepository>()));
  gh.lazySingleton<_i533.UpdateUserPhoneUsecase>(() =>
      _i533.UpdateUserPhoneUsecase(repository: gh<_i133.AuthRepository>()));
  gh.lazySingleton<_i664.UpdateUserUsecase>(
      () => _i664.UpdateUserUsecase(repository: gh<_i133.AuthRepository>()));
  gh.lazySingleton<_i441.GoogleAuthUsecase>(
      () => _i441.GoogleAuthUsecase(repository: gh<_i133.AuthRepository>()));
  gh.lazySingleton<_i828.YoureventBloc>(() => _i828.YoureventBloc(
        getUserEventUsecase: gh<_i103.GetUserEventUsecase>(),
        getEventDetailsUsecase: gh<_i172.GetEventDetailsUsecase>(),
        saveEventUsecase: gh<_i312.SaveEventUsecase>(),
        unSaveEventUsecase: gh<_i764.UnSaveEventUsecase>(),
        getOrderSummaryUsecase: gh<_i876.GetOrderSummaryUsecase>(),
        updateOrderSummaryUsecase: gh<_i127.UpdateOrderSummaryUsecase>(),
        purchaseTicketUsecase: gh<_i762.PurchaseTicketUsecase>(),
        getOrderDetailsUsecase: gh<_i1030.GetOrderDetailsUsecase>(),
        getUserTicketsUsecase: gh<_i552.GetUserTicketsUsecase>(),
      ));
  gh.lazySingleton<_i581.AuthBloc>(() => _i581.AuthBloc(
        registerUsecase: gh<_i768.RegisterUsecase>(),
        verifyemailUsecase: gh<_i404.VerifyemailUsecase>(),
        updateUserPhoneUsecase: gh<_i533.UpdateUserPhoneUsecase>(),
        verifyphoneUsecase: gh<_i98.VerifyphoneUsecase>(),
        updateUserUsecase: gh<_i664.UpdateUserUsecase>(),
        googleAuthUsecase: gh<_i441.GoogleAuthUsecase>(),
        appleAuthUsecase: gh<_i719.AppleAuthUsecase>(),
        logoutUsecase: gh<_i341.LogoutUsecase>(),
      ));
  gh.lazySingleton<_i46.ProfileBloc>(() => _i46.ProfileBloc(
        deletePhotoUsecase: gh<_i914.DeletePhotoUsecase>(),
        updateUserPhotoUsecase: gh<_i1057.UpdateUserPhotoUsecase>(),
        updateUserUsecase: gh<_i604.UpdateUserProfileUsecase>(),
        updateUserEmailUsecase: gh<_i203.UpdateUserEmailUsecase>(),
        verifyUserEmailUsecase: gh<_i935.VerifyUserEmailUsecase>(),
        updateUserPhoneUsecase: gh<_i533.UpdateUserPhoneUsecase>(),
        verifyUserPhoneUsecase: gh<_i678.VerifyUserPhoneUsecase>(),
        updateUserInterestsUsecase: gh<_i169.UpdateUserInterestsUsecase>(),
        updateNotificationPreferenceUsecase:
            gh<_i483.UpdateNotificationPreferenceUsecase>(),
        updateLanguagePreferenceUsecase:
            gh<_i618.UpdateLanguagePreferenceUsecase>(),
        updateSharePrivateDataUsecase:
            gh<_i701.UpdateSharePrivateDataUsecase>(),
        getUserUsecase: gh<_i803.GetUserUsecase>(),
        deleteUserUsecase: gh<_i116.DeleteUserUsecase>(),
        localDataStorage: gh<_i903.LocalDataStorage>(),
      ));
  return getIt;
}

class _$RegisterModule extends _i561.RegisterModule {}
