import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/l10n/l10n.dart';

class YourEvent extends StatelessWidget {
  const YourEvent({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CustomScaffold(
      body: Center(
        child: Text(l10n.yourEvents),
      ),
    );
  }
}
