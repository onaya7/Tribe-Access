import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/gen/assets.gen.dart';

class UndefinedRoute extends StatelessWidget {
  const UndefinedRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(
        titleText: '404',
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.icons.linkBreak.svg(
            colorFilter: const ColorFilter.mode(
              AppColor.white,
              BlendMode.srcIn,
            ),
            width: 32,
            height: 32,
          ),
          const SizedBox(height: 15),
          const Text(
            '404 Page Not Found',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          const Text(
            'The link you followed may be broken, or the page may have been removed.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
