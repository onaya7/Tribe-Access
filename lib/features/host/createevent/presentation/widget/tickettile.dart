import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/extensions/int_extension.dart';
import 'package:tribe/gen/assets.gen.dart';

class TicketTile extends StatelessWidget {
  const TicketTile({required this.title, required this.price, super.key, this.onEdit, this.onDuplicate, this.onDelete});

  final String title;
  final int price;
  final VoidCallback? onEdit;
  final VoidCallback? onDuplicate;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppColor.black100, borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.only(left: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14)),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(price.toCurrency(), style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14)),
              PopupMenuButton<String>(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.transparent, borderRadius: BorderRadius.circular(20)),
                  child: const Icon(Icons.more_vert, color: AppColor.white, size: 18),
                ),
                color: AppColor.black100,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                onSelected: _handleAction,
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  // PopupMenuItem<String>(
                  //   value: 'Edit',
                  //   child: SizedBox(
                  //     width: 120,
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         Text(
                  //           'Edit',
                  //           style: Theme.of(
                  //             context,
                  //           ).textTheme.bodyMedium?.copyWith(fontSize: 14, color: AppColor.white),
                  //         ),
                  //         Assets.icons.edit.svg(width: 15, height: 15),
                  //       ],
                  //     ),
                  //   ),
                  // ),
                  // PopupMenuItem<String>(
                  //   value: 'Duplicate',
                  //   child: SizedBox(
                  //     width: 120,
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       children: [
                  //         Text(
                  //           'Duplicate',
                  //           style: Theme.of(
                  //             context,
                  //           ).textTheme.bodyMedium?.copyWith(fontSize: 14, color: AppColor.white),
                  //         ),
                  //         Assets.icons.duplicate.svg(width: 15, height: 15), // Add your duplicate icon
                  //       ],
                  //     ),
                  //   ),
                  // ),
                  PopupMenuItem<String>(
                    value: 'Delete',
                    child: SizedBox(
                      width: 120,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Delete',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(fontSize: 14, color: AppColor.white),
                          ),
                          Assets.icons.delete.svg(width: 15, height: 15), // Add your delete icon
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _handleAction(String action) {
    switch (action) {
      case 'Edit':
        onEdit?.call();
      case 'Duplicate':
        onDuplicate?.call();
      case 'Delete':
        onDelete?.call();
    }
  }
}
