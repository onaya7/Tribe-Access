import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';
import 'package:tribe/config/navigators/routes_generator.dart';
import 'package:tribe/config/theme/theme.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tribe/features/home/presentation/bloc/home_bloc.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/features/radar/presentation/bloc/radar_bloc.dart';
import 'package:tribe/features/yourevent/presentation/bloc/yourevent_bloc.dart';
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
        BlocProvider<HomeBloc>(
          create: (context) => sl<HomeBloc>(),
        ),
        BlocProvider<RadarBloc>(
          create: (context) => sl<RadarBloc>(),
        ),
        BlocProvider<YoureventBloc>(
          create: (context) => sl<YoureventBloc>(),
        ),
        BlocProvider<ProfileBloc>(
          create: (context) => sl<ProfileBloc>(),
        ),
      ],
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          Locale? locale;
          if (state.user.useSystemlanguage == false) {
            logger.d('Language: ${state.user.languagePreference}');
            locale = Locale(state.user.languagePreference!);
          } else {
            locale = null;
          }
          return ToastificationWrapper(
            child: MaterialApp.router(
              title: 'Tribe',
              debugShowCheckedModeBanner: false,
              locale: locale,
              builder: DevicePreview.appBuilder,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: ThemeMode.dark,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              routerDelegate: RoutesGenerator.router.routerDelegate,
              routeInformationParser: RoutesGenerator.router.routeInformationParser,
              routeInformationProvider: RoutesGenerator.router.routeInformationProvider,
            ),
          );
        },
      ),
    );
  }
}
