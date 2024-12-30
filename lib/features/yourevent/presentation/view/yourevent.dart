import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_pagetransformer.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/features/yourevent/presentation/bloc/yourevent_bloc.dart';
import 'package:tribe/features/yourevent/presentation/widget/all.dart';
import 'package:tribe/features/yourevent/presentation/widget/attending.dart';
import 'package:tribe/features/yourevent/presentation/widget/saved.dart';
import 'package:tribe/features/yourevent/presentation/widget/youreventappbar.dart';

class YourEvents extends StatefulWidget {
  const YourEvents({super.key});

  @override
  State<YourEvents> createState() => _YourEventsState();
}

class _YourEventsState extends State<YourEvents> {
  late int _selectedIndex;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
    _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        useLeading: false,
        bottom: YourEventAppBar(
          selectedIndex: _selectedIndex,
          onChange: ({required index}) {
            _onTabChanged(index);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CustomPageTransformer(
                pageController: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                children: const [
                  All(),
                  Attending(),
                  Saved(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onTabChanged(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    switch (index) {
      case 0:
        context.read<YoureventBloc>().add(const GetUserEvent(status: 'all'));
      case 1:
        context.read<YoureventBloc>().add(const GetUserEvent(status: 'attending'));
      case 2:
        context.read<YoureventBloc>().add(const GetUserEvent(status: 'saved'));
      default:
        break;
    }
  }
}
