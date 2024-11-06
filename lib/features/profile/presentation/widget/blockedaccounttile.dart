import 'package:flutter/material.dart';
import 'package:tribe/features/profile/presentation/widget/profilebtn.dart';
import 'package:tribe/l10n/l10n.dart';

class BlockedAccountTile extends StatelessWidget {
  const BlockedAccountTile({
    required this.title,
    required this.onTap,
    super.key,
  });

  final String title;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.w500),
          ),
          ProfileBtn(
            title: l10n.unblock,
            onTap: onTap,
            width: 97,
          ),
        ],
      ),
    );
  }
}
