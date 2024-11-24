import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/yourevent/presentation/widget/all.dart';
import 'package:tribe/features/yourevent/presentation/widget/attending.dart';
import 'package:tribe/features/yourevent/presentation/widget/eventappbarfilter.dart';
import 'package:tribe/features/yourevent/presentation/widget/saved.dart';

class YourEvent extends StatefulWidget {
  const YourEvent({super.key});

  @override
  State<YourEvent> createState() => _YourEventState();
}

class _YourEventState extends State<YourEvent> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Events',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              AppSizes.h(16),
              Row(
                children: [
                  EventAppBarFilter(
                    selectedIndex: _selectedIndex,
                    onChange: (index) {
                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                  ),
                ],
              ),
              AppSizes.h(16),
              Expanded(
                child: IndexedStack(
                  index: _selectedIndex,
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
      ),
    );
  }
}
