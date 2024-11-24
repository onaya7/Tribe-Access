import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';
import 'package:tribe/config/navigators/routes_generator.dart';
import 'package:tribe/config/navigators/routes_manager.dart';
import 'package:tribe/config/theme/theme.dart';
import 'package:tribe/core/constants/keys.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/l10n/arb/app_localizations.dart';
import 'package:tribe/utils/logger.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (context) => sl<AuthBloc>(),
        ),
        BlocProvider<ProfileBloc>(
          create: (context) => sl<ProfileBloc>()..add(const GetUserEvent()),
        ),
      ],
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          Locale? locale;
          if (state.user.useSystemlanguage == false) {
            logger.d('Language: ${state.user.languagePreference}');
            locale = Locale(state.user.languagePreference!);
          } else {
            // locale = const Locale('en');
            locale = null;
          }
          return ToastificationWrapper(
            child: MaterialApp(
              title: 'Tribe',
              debugShowCheckedModeBanner: false,
              locale: locale,
              builder: DevicePreview.appBuilder,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: ThemeMode.dark,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              navigatorKey: Keys.navigatorKey,
              onGenerateRoute: RoutesGenerator.onGenerateRoute,
              initialRoute: RoutesManager.splashRoute,
            ),
          );
        },
      ),
    );
  }
}
