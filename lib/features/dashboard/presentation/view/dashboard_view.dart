import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_navigationbar.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/features/home/presentation/view/home.dart';
import 'package:tribe/features/profile/presentation/view/profile.dart';
import 'package:tribe/features/radar/presentation/view/radar.dart';
import 'package:tribe/features/yourevent/presentation/view/yourevent.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  @override
  void initState() {
    super.initState();
  }

  final List<Widget> _pages = [
    const Home(),
    const Radar(),
    const YourEvent(),
    const Profile(),
  ];

  int _selectedIndex = 0;

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: _pages.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: CustomNavigationBar(
        selectedIndex: _selectedIndex,
        onChange: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
