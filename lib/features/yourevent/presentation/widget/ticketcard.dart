import 'package:flutter/material.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/yourevent/data/models/paidticket_model.dart';

class TicketCard extends StatelessWidget {
  const TicketCard({
    required this.card,
    required this.index,
    this.showAll = false,
    super.key,
  });

  final PaidTicket card;
  final int index;
  final bool showAll;

  @override
  Widget build(BuildContext context) {
    List<LinearGradient> getColorSchemes() {
      return [
        const LinearGradient(
          colors: [Colors.purple, Colors.deepPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        const LinearGradient(
          colors: [Colors.blue, Colors.indigo],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        const LinearGradient(
          colors: [Colors.teal, Colors.cyan],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        const LinearGradient(
          colors: [Colors.green, Colors.lightGreen],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        const LinearGradient(
          colors: [Colors.amber, Colors.orange],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        const LinearGradient(
          colors: [Colors.red, Colors.redAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ];
    }

    final gradients = getColorSchemes();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        gradient: gradients[index % gradients.length],
      ),
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  card.ticketId?.name ?? '',
                  style: const TextStyle(
                    fontSize: 20,
                    color: AppColor.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              AppSizes.w(8),
              Text(
                UiHelpers.formatDateTime(card.eventId?.date?.start ?? DateTime.now()),
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColor.white,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          AppSizes.h(12),
          const Text(
            'Ticket Type',
            style: TextStyle(
              fontSize: 14,
              color: AppColor.white,
              fontWeight: FontWeight.w400,
            ),
          ),
          AppSizes.h(2),
          Text(
            card.ticketId?.ticketType ?? '',
            style: const TextStyle(
              fontSize: 14,
              color: AppColor.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (showAll)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSizes.h(12),
                const Text(
                  'Address',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColor.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                AppSizes.h(2),
                Text(
                  card.eventId?.location?.address ?? '',
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColor.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                AppSizes.h(12),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: CustomButton(
                    text: 'More Info',
                    textColor: AppColor.black,
                    backgroundColor: AppColor.white,
                    onPressed: () => UiHelpers.navigateToPage(
                      context,
                      RoutesName.eventDetailsRoute,
                      pathParameters: {'eventId': card.eventId?.id ?? ''},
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
