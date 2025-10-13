import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/gen/assets.gen.dart';

/// Small reusable loading indicator used across the app.
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key, this.size = 20, this.color = AppColor.white});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SpinKitCircle(color: Theme.of(context).colorScheme.primary, size: size),
    );
  }
}

/// Generic error UI with an optional retry action.
class ErrorStateWidget extends StatelessWidget {
  const ErrorStateWidget({
    super.key,
    this.message = 'Something went wrong. Please try again.',
    this.icon = Icons.error,
    this.iconColor = AppColor.red,
    this.showRetry = true,
    this.onRetry,
  });

  final String message;
  final IconData icon;
  final Color iconColor;
  final bool showRetry;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Assets.icons.location.svg(colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn), width: 60, height: 60),
          AppSizes.h(8),
          Text(message, textAlign: TextAlign.center),
          if (showRetry && onRetry != null) ...[
            AppSizes.h(12),
            ElevatedButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ],
      ),
    );
  }
}
