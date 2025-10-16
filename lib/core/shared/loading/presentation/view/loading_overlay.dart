import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/shared/loading/presentation/cubit/loading_cubit.dart';
import 'package:tribe/gen/assets.gen.dart';

class LoadingOverlay extends StatelessWidget {
  const LoadingOverlay({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoadingCubit, bool>(
      builder: (context, isLoading) {
        return Stack(
          children: [
            child,
            if (isLoading)
              Positioned.fill(
                child: AbsorbPointer(
                  child: ColoredBox(
                    color: Colors.black.withValues(alpha: 0.9),
                    child: Center(
                      child: SizedBox(
                        width: 70,
                        height: 60,
                        child: Assets.images.walkingTicky.image(width: 300, height: 300),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
