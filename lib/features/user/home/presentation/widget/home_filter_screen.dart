import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/extensions/build_context_extension.dart';
import 'package:tribe/gen/assets.gen.dart';

class HomeFilterScreen extends StatelessWidget {
  const HomeFilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: Stack(
        children: [
          Positioned(child: Assets.images.tickyWaving.image()),
          Column(
            children: [
              Text(
                'See what’s happening around you',
                style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700, fontSize: 28, height: 36),
              ),
              //1. search Bar

              //2. use current location button
              FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  maximumSize: const Size(196, 36),
                  shape: const RoundedRectangleBorder(),
                ),
                child: Text(
                  'Use Current Location',
                  style: context.textTheme.titleMedium?.copyWith(
                    color: Colors.black,
                    fontSize: 14,
                    height: 1.14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
