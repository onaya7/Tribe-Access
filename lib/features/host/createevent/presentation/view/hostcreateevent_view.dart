import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/auth/presentation/widget/pageindicator.dart';
import 'package:tribe/features/host/createevent/presentation/widget/eventstep1.dart';

class HostCreateEventView extends StatefulWidget {
  const HostCreateEventView({super.key});

  @override
  State<HostCreateEventView> createState() => _HostCreateEventViewState();
}

class _HostCreateEventViewState extends State<HostCreateEventView> {
  final _pageController = PageController();
  late int _position;

  @override
  void initState() {
    _position = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(
        backgroundColor: Colors.transparent,
        useLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Create Event',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 30),
            ),
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView(
                  controller: _pageController,
                  // physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    EventStep1(),
                    Center(child: Text('Page 2')),
                    Center(child: Text('Page 3')),
                  ],
                  onPageChanged: (index) {
                    setState(() {
                      _position = index;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 80,
        padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
        child: Column(
          children: [
            PageIndicator(itemCount: 3, currentIndex: _position),
            AppSizes.h(15),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: 'Next',
                backgroundColor: AppColor.gray12,
                onPressed: () {
                  if (_position < 2) {
                    _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                  } else {}
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
