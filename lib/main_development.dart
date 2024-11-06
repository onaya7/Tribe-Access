import 'package:device_preview/device_preview.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:tribe/app/app.dart';
import 'package:tribe/bootstrap.dart';
import 'package:tribe/core/constants/env.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/local_data/model/devicedetails_model.dart';
import 'package:tribe/features/auth/data/models/user_model.dart';
import 'package:tribe/gen/assets.gen.dart';

void main() async {
  await dotenv.load(
    fileName: Assets.aDev,
  );
  await Hive.initFlutter();
  Hive.registerAdapter(DeviceDetailsModelAdapter());
  Hive.registerAdapter(UserModelAdapter());
  await Hive.openBox<dynamic>(Env.tribeDb);
  configureDependencies();
  await bootstrap(
    () => DevicePreview(
      builder: (context) {
        return const App();
      },
    ),
  );
}
