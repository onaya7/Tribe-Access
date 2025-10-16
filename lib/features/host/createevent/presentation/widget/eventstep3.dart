import 'package:flutter/material.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/host/createevent/presentation/widget/event_states.dart';
import 'package:tribe/features/host/createevent/presentation/widget/tickettile.dart';
import 'package:tribe/utils/logger.dart';

class EventStep3 extends StatefulWidget {
  const EventStep3({super.key});

  @override
  State<EventStep3> createState() => _EventStep3State();
}

class _EventStep3State extends State<EventStep3> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Tickets*',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            GestureDetector(
              onTap: () => UiHelpers.navigateToPage(
                context,
                RoutesName.eventStateRoute,
                extra: {'status': EventStatus.created.name, 'id': 'ji0020'},
              ),
              child: const Icon(Icons.add_circle_outline, color: AppColor.white, size: 18),
            ),
          ],
        ),
        AppSizes.h(10),
        ListView.separated(
          itemCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => AppSizes.h(10),
          itemBuilder: (context, index) {
            return TicketTile(
              title: 'Default Ticket',
              price: r'$10.00',
              onEdit: () {
                logger.i('Edit ticket tapped');
              },
              onDuplicate: () {
                logger.i('Duplicate ticket tapped');
              },
              onDelete: () {
                logger.i('Delete ticket tapped');
              },
            );
          },
        ),
        AppSizes.h(20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Promo Code',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            GestureDetector(
              onTap: () {},
              child: const Icon(Icons.add_circle_outline, color: AppColor.white, size: 18),
            ),
          ],
        ),
        AppSizes.h(20),
        ListView.separated(
          itemCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => AppSizes.h(10),
          itemBuilder: (context, index) {
            return TicketTile(
              title: 'Default Promo Code',
              price: '10% Off',
              onEdit: () {
                logger.i('Edit ticket tapped');
              },
              onDuplicate: () {
                logger.i('Duplicate ticket tapped');
              },
              onDelete: () {
                logger.i('Delete ticket tapped');
              },
            );
          },
        ),
      ],
    );
  }
}
