import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';
import 'package:tribe/app/presentation/cubit/appview_cubit.dart';
import 'package:tribe/config/navigators/routes_generator.dart';
import 'package:tribe/config/theme/theme.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/services/force_update_service/cubit/force_update_cubit.dart';
import 'package:tribe/core/shared/loading/presentation/cubit/loading_cubit.dart';
import 'package:tribe/core/shared/loading/presentation/view/loading_overlay.dart';
import 'package:tribe/core/shared/location/presentation/cubit/getplacedetails_cubit.dart';
import 'package:tribe/core/shared/location/presentation/cubit/getplaces_cubit.dart';
import 'package:tribe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/createevent_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/createticket_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/deleteeventimage_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/editevent_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/geteventbyid_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/gettickets_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/publishevent_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/tevent_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/uploadeventimage_cubit.dart';
import 'package:tribe/features/host/home/presentation/cubit/gethomedashboard_cubit.dart';
import 'package:tribe/features/host/yourevent/presentation/cubit/geteventstats_cubit.dart';
import 'package:tribe/features/host/yourevent/presentation/cubit/getyourevent_cubit.dart';
import 'package:tribe/features/user/home/presentation/bloc/home_bloc.dart';
import 'package:tribe/features/user/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/features/user/profile/presentation/cubit/connectexistingstripe_cubit.dart';
import 'package:tribe/features/user/profile/presentation/cubit/connecttostripe_cubit.dart';
import 'package:tribe/features/user/profile/presentation/cubit/disconnectfromstripe_cubit.dart';
import 'package:tribe/features/user/profile/presentation/cubit/getstripeonboarding_cubit.dart';
import 'package:tribe/features/user/profile/presentation/cubit/getuserpayouts_cubit.dart';
import 'package:tribe/features/user/radar/presentation/bloc/radarbloc/radar_bloc.dart';
import 'package:tribe/features/user/yourevent/presentation/bloc/yourevent_bloc.dart';
import 'package:tribe/features/user/yourevent/presentation/cubit/scanticket_cubit.dart';
import 'package:tribe/l10n/arb/app_localizations.dart';
import 'package:tribe/utils/logger.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LoadingCubit>(create: (_) => LoadingCubit()),
        BlocProvider<AuthBloc>(create: (context) => sl<AuthBloc>()),
        BlocProvider<HomeBloc>(create: (context) => sl<HomeBloc>()),
        BlocProvider<RadarBloc>(create: (context) => sl<RadarBloc>()),
        BlocProvider<YoureventBloc>(create: (context) => sl<YoureventBloc>()),
        BlocProvider<ProfileBloc>(create: (context) => sl<ProfileBloc>()),
        BlocProvider<ForceUpdateCubit>(create: (context) => sl<ForceUpdateCubit>()),
        BlocProvider<ForceUpdateCubit>(create: (context) => sl<ForceUpdateCubit>()),
        BlocProvider<AppviewCubit>(create: (context) => sl<AppviewCubit>()),
        BlocProvider<ScanticketCubit>(create: (context) => sl<ScanticketCubit>()),
        BlocProvider<GetplacesCubit>(create: (context) => sl<GetplacesCubit>()),
        BlocProvider<GetplacedetailsCubit>(create: (context) => sl<GetplacedetailsCubit>()),
        BlocProvider<GethomedashboardCubit>(create: (context) => sl<GethomedashboardCubit>()),
        BlocProvider<GeteventstatsCubit>(create: (context) => sl<GeteventstatsCubit>()),
        BlocProvider<GetyoureventCubit>(create: (context) => sl<GetyoureventCubit>()),
        BlocProvider<CreateeventCubit>(create: (context) => sl<CreateeventCubit>()),
        BlocProvider<EditeventCubit>(create: (context) => sl<EditeventCubit>()),
        BlocProvider<PublisheventCubit>(create: (context) => sl<PublisheventCubit>()),
        BlocProvider<UploadeventimageCubit>(create: (context) => sl<UploadeventimageCubit>()),
        BlocProvider<DeleteeventimageCubit>(create: (context) => sl<DeleteeventimageCubit>()),
        BlocProvider<TeventCubit>(create: (context) => sl<TeventCubit>()),
        BlocProvider<GetticketsCubit>(create: (context) => sl<GetticketsCubit>()),
        BlocProvider<CreateticketCubit>(create: (context) => sl<CreateticketCubit>()),
        BlocProvider<GetuserpayoutsCubit>(create: (context) => sl<GetuserpayoutsCubit>()),
        BlocProvider<GetstripeonboardingCubit>(create: (context) => sl<GetstripeonboardingCubit>()),
        BlocProvider<ConnecttostripeCubit>(create: (context) => sl<ConnecttostripeCubit>()),
        BlocProvider<ConnectexistingstripeCubit>(create: (context) => sl<ConnectexistingstripeCubit>()),
        BlocProvider<DisconnectfromstripeCubit>(create: (context) => sl<DisconnectfromstripeCubit>()),
        BlocProvider<GeteventbyidCubit>(create: (context) => sl<GeteventbyidCubit>()),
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
              builder: (context, child) => LoadingOverlay(
                child: Builder(
                  builder: (context) {
                    return DevicePreview.appBuilder(context, child);
                  },
                ),
              ),
              // builder: DevicePreview.appBuilder,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: ThemeMode.dark,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              routerConfig: RoutesGenerator.router,
            ),
          );
        },
      ),
    );
  }
}
