import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/host/home/presentation/widget/hometile.dart';
import 'package:tribe/features/host/home/presentation/widget/nexteventcard.dart';
import 'package:tribe/features/host/yourevent/presentation/widget/statcard.dart';
import 'package:tribe/gen/assets.gen.dart';

class ManageEventView extends StatefulWidget {
  const ManageEventView({super.key});

  @override
  State<ManageEventView> createState() => _ManageEventViewState();
}

class _ManageEventViewState extends State<ManageEventView> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppBar(backgroundColor: Colors.transparent),
      body: Container(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        decoration: BoxDecoration(
          image: DecorationImage(image: Assets.images.backgroundGlow.image().image, fit: BoxFit.cover),
        ),
        child: SafeArea(
          child: ListView(
            children: [
              const NextEventCard(removeStatistics: true),
              AppSizes.h(23),
              Text(
                'Event Stats',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              AppSizes.h(12),
              SizedBox(
                height: 200,
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  children: const [StatsCard(), StatsCard(), StatsCard()],
                ),
              ),
              AppSizes.h(10),
              Align(
                child: AnimatedSmoothIndicator(
                  activeIndex: _currentPage,
                  count: 3,
                  effect: ExpandingDotsEffect(
                    dotWidth: 10,
                    dotHeight: 6,
                    activeDotColor: AppColor.white,
                    dotColor: AppColor.gray10,
                  ),
                ),
              ),
              AppSizes.h(23),
              Container(
                decoration: BoxDecoration(color: AppColor.black, borderRadius: BorderRadius.circular(10)),
                child: Column(
                  children: [
                    Hometile(
                      title: 'Scan Tickets',
                      onTap: () => UiHelpers.navigateToPage(context, RoutesName.scanticketRoute),
                    ),
                    Hometile(title: 'Guestlist', onTap: () {}),
                    Hometile(title: 'Preview Event', onTap: () {}),
                    Hometile(title: 'Edit Event', onTap: () {}),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
