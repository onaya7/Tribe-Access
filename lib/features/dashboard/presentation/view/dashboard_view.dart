import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_navigationbar.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/enums.dart';
import 'package:tribe/features/home/presentation/bloc/home_bloc.dart';
import 'package:tribe/features/home/presentation/view/home.dart';
import 'package:tribe/features/profile/presentation/view/profile.dart';
import 'package:tribe/features/radar/presentation/view/radar.dart';
import 'package:tribe/features/yourevent/presentation/bloc/yourevent_bloc.dart';
import 'package:tribe/features/yourevent/presentation/view/yourevent.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  late DashboardTab _currentTab;

  @override
  void initState() {
    _currentTab = DashboardTab.home;
    super.initState();
    initialize();
  }

  void initialize() {
    context.read<HomeBloc>().add(const GetEventWithLimitEvent(page: '1', limit: '10'));
    context.read<YoureventBloc>().add(const GetUserEvent(status: 'all'));
  }

  void _goToTab(DashboardTab tabItem) {
    setState(() {
      _currentTab = tabItem;
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          child: IndexedStack(
            index: DashboardTab.values.indexOf(_currentTab),
            children: const [
              Home(),
              Radar(),
              YourEvents(),
              Profile(),
            ],
          )),
      bottomNavigationBar: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
        child: CustomNavigationBar(
          selectedIndex: DashboardTab.values.indexOf(_currentTab),
          onChange: (index) {
            _goToTab(DashboardTab.values[index]);
          },
        ),
      ),
    );
  }
}
