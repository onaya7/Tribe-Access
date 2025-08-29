import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/host/home/presentation/widget/nexteventcard.dart';
import 'package:tribe/gen/assets.gen.dart';

class HostYourEventView extends StatelessWidget {
  const HostYourEventView({super.key});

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
              'Your Upcoming Events',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 30),
            ),
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        decoration: BoxDecoration(
          image: DecorationImage(image: Assets.images.backgroundGlow.image().image, fit: BoxFit.cover),
        ),
        child: SafeArea(
          child: ListView.separated(
            itemCount: 10,
            separatorBuilder: (context, index) => AppSizes.h(12),
            itemBuilder: (context, index) {
              return const NextEventCard();
            },
          ),
        ),
      ),
    );
  }
}
