import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/home/presentation/widget/concerts.dart';
import 'package:tribe/features/home/presentation/widget/djs.dart';
import 'package:tribe/features/home/presentation/widget/explore.dart';
import 'package:tribe/features/home/presentation/widget/happennow.dart';
import 'package:tribe/features/home/presentation/widget/homeappbarfilter.dart';
import 'package:tribe/features/home/presentation/widget/notificationicon.dart';
import 'package:tribe/gen/assets.gen.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late int _selectedIndex;
  bool _isHeaderVisible = true;

  void _setHeaderVisibility({required bool isVisible}) {
    if (_isHeaderVisible != isVisible) {
      setState(() {
        _isHeaderVisible = isVisible;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: Assets.images.backgroundGlow.image().image,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                if (_isHeaderVisible)
                  Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Row(
                      children: [
                        const NotificationIcon(
                          hasNotification: true,
                        ),
                        AppSizes.w(8),
                        HomeAppBarFilter(
                          selectedIndex: _selectedIndex,
                          onChange: (index) {
                            setState(() {
                              _selectedIndex = index;
                            });
                          },
                        ),
                      ],
                    ),
                  ).animate().slide(
                        begin: const Offset(0, -1),
                        delay: 100.ms,
                        duration: 300.ms,
                        curve: Curves.easeInOut,
                      )
                else
                  const SizedBox.shrink(),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      child: IndexedStack(
                        index: _selectedIndex,
                        children: [
                          Explore(setHeaderVisibility: _setHeaderVisibility),
                          const HappenNow(),
                          const Djs(),
                          const Concerts(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: _isHeaderVisible
          ? Container(
              color: Colors.transparent,
              padding: const EdgeInsets.all(20),
              child: Container(
                width: AppSizes.screenWidth(context),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: AppColor.gray10.withOpacity(0.5), width: 1),
                ),
                child: Row(
                  children: [
                    Assets.icons.search.svg(),
                    AppSizes.w(8),
                    Text(
                      'Search',
                      style: TextStyle(
                        color: AppColor.gray1,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().slide(
                begin: const Offset(0, 1),
                delay: 100.ms,
                duration: 300.ms,
                curve: Curves.easeInOut,
              )
          : const SizedBox.shrink(),
    );
  }
}
