import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/config/navigators/routes_path.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_errorstate.dart';
import 'package:tribe/core/components/custom_interneterror.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customloading.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/extensions/int_extension.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/yourevent/presentation/bloc/yourevent_bloc.dart';
import 'package:tribe/features/yourevent/presentation/widget/orderpurchasedcard.dart';
import 'package:tribe/features/yourevent/presentation/widget/ordersummarycard.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';

class OrderCompletedView extends StatefulWidget {
  const OrderCompletedView({required this.paymentId, super.key});
  final String paymentId;

  @override
  State<OrderCompletedView> createState() => _OrderCompletedViewState();
}

class _OrderCompletedViewState extends State<OrderCompletedView> {
  @override
  void initState() {
    super.initState();
    getOrderDetails();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: BlocBuilder<YoureventBloc, YourEventState>(
        builder: (context, state) {
          if (state.status == YourEventStatus.getOrderDetailsLoading) {
            return const CustomLoading(title: '', subtitile: '');
          } else if (state.status == YourEventStatus.getOrderDetailsError) {
            if (state.errorMessage.startsWith('Please')) {
              return CustomInternetError(
                title: l10n.internetError,
                useBtn: true,
                onPressed: () => getOrderDetails(),
              );
            }
            return CustomErrorState(
              title: 'Error getting order details',
              subtitile: 'Please try again',
              useBtn: true,
              onPressed: () => getOrderDetails(),
            );
          }
          final eventName = state.orderDetails?.event?.name ?? 'N/A';
          final eventDescription = state.orderDetails?.event?.info ?? 'N/A';
          final eventDate = UiHelpers.formatDateTime(state.orderDetails?.event?.timeDate?.start ?? DateTime.now());
          final eventAddress = state.orderDetails?.event?.address?.address ?? 'N/A';
          final orderId = state.orderDetails?.order?.id ?? 'N/A';
          final purchaseDate = state.orderDetails?.order?.purchaseDate ?? 'N/A';
          final itemPurchased = state.orderDetails?.order?.tickets
                  ?.map((item) => '${item.ticketId?.name} - ${item.price?.toCurrency()} x ${item.quantity}')
                  .join(', ') ??
              'N/A';
          final totalAmount = state.orderDetails?.order?.totalAmount?.toCurrency() ?? 'N/A';
          return Padding(
            padding: const EdgeInsets.fromLTRB(15, 10, 15, 30),
            child: Column(
              children: [
                Assets.icons.checkCircle.svg(
                  width: 32,
                  height: 32,
                ),
                AppSizes.h(12),
                Text(
                  l10n.orderComplete,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                AppSizes.h(12),
                SizedBox(
                  width: 280,
                  child: Column(
                    children: [
                      Text(
                        l10n.orderCompleteDesc1,
                        textAlign: TextAlign.center,
                        style:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                      ),
                      AppSizes.h(12),
                      Text(
                        l10n.orderCompleteDesc2,
                        textAlign: TextAlign.center,
                        style:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                ),
                AppSizes.h(24),
                OrderSummaryCard(
                  eventName: eventName,
                  eventDescription: eventDescription,
                  eventDate: eventDate,
                  eventAddress: eventAddress,
                ),
                AppSizes.h(12),
                OrderPurchasedCard(
                  orderId: orderId,
                  purchasedDate: purchaseDate,
                  itemPurchased: itemPurchased,
                  totalAmount: totalAmount,
                ),
                AppSizes.h(40),
                SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                      text: l10n.gotoYourEvents,
                      textColor: AppColor.black,
                      backgroundColor: AppColor.white,
                      onPressed: () {
                        UiHelpers.goToPage(context, RoutesPath.yourEventsTab);
                        context.read<YoureventBloc>().add(const GetUserEvent(status: 'all'));
                        context.read<YoureventBloc>().add(const GetUserTickets());
                      }),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void getOrderDetails() {
    context.read<YoureventBloc>().add(GetOrderDetails(paymentId: widget.paymentId));
  }
}
