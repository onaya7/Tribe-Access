import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_scaffold.dart';

class UndefinedRoute extends StatelessWidget {
  const UndefinedRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: AppBar(title: const Text('404')),
      body: const Center(
        child: Text('404 Page Not Found'),
      ),
    );
  }
}
