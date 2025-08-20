import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:tribe/app/app.dart';
import 'package:tribe/bootstrap.dart';
import 'package:tribe/core/constants/env.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/services/firebase/messaging/firebasemessaging_service.dart';
import 'package:tribe/core/services/force_update_service/tribe_remote_config_service.dart';
import 'package:tribe/core/services/localnotification/localnotification_service.dart';
import 'package:tribe/core/services/location/location_service.dart';
import 'package:tribe/firebase_options.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/hive_registrar.g.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: Assets.aDev);
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Hive.initFlutter();
  Hive.registerAdapters();
  await Hive.openBox<dynamic>(Env.tribeDb);
  configureDependencies();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Stripe.publishableKey = Env.stripePublishableKey;
  Stripe.merchantIdentifier = Env.stripeMerchantIdentifier;
  await Stripe.instance.applySettings();
  await bootstrap(
    () => DevicePreview(
      builder: (context) {
        return const App();
      },
    ),
  );
  _initializeBackgroundServices();
}

/// Initialize services that are not critical for app startup
void _initializeBackgroundServices() {
  Future.wait([
    sl<FirebaseMessagingService>().init(),
    sl<LocalNotificationServices>().init(),
    sl<LocationService>().requestPermission(),
    sl<TribeFirebaseRemoteConfig>().initialize(),
  ]).catchError((dynamic error) {
    debugPrint('Background service initialization error: $error');
    return <void>[];
  });
}
