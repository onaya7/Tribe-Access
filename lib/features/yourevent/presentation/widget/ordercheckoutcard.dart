import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/extensions/int_extension.dart';
import 'package:tribe/features/yourevent/data/models/ordersummary_model.dart';
import 'package:tribe/l10n/l10n.dart';

class OrderCheckoutCard extends StatelessWidget {
  const OrderCheckoutCard({
    this.tickets,
    this.subtotal = 0,
    this.fees = 0,
    this.total = 0,
    this.isLoading = false,
    super.key,
  });
  final List<Ticket>? tickets;
  final int? subtotal;
  final int? fees;
  final int? total;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.checkout,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        AppSizes.h(24),
        Stack(
          children: [
            if (isLoading)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(10)),
                  child: const Center(
                    child: SpinKitFadingCircle(
                      color: AppColor.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            Column(
              children: [
                ListView.separated(
                  padding: const EdgeInsets.only(bottom: 20),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: tickets?.length ?? 0,
                  separatorBuilder: (_, __) => AppSizes.h(20),
                  itemBuilder: (context, index) {
                    final data = tickets?[index];
                    final ticketType = data?.name ?? 'Regular';
                    final ticketPrice = data?.price?.toCurrency() ?? 0;
                    final ticketQuantity = data?.quantity ?? 0;
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$ticketType - #$ticketQuantity',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                        Text(
                          '$ticketPrice',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontSize: 12, fontWeight: FontWeight.w600),
                        ),
                      ],
                    )
                        .animate()
                        .flipH(
                          delay: 100.ms,
                          duration: 500.ms,
                        )
                        .then(
                          delay: 500.ms,
                        );
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.subTotal,
                      style:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                    ),
                    Text(
                      '${subtotal?.toCurrency()}',
                      style:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
                AppSizes.h(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.fees,
                      style:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                    ),
                    Text(
                      '${fees?.toCurrency()}',
                      style:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
                AppSizes.h(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.total,
                      style:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '${total?.toCurrency()}',
                      style:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
