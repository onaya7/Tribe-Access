import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/config/navigators/routes_path.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_checkbox.dart';
import 'package:tribe/core/components/custom_divider.dart';
import 'package:tribe/core/components/custom_errorstate.dart';
import 'package:tribe/core/components/custom_interneterror.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customloading.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/constants/enums.dart';
import 'package:tribe/core/extensions/int_extension.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/user/yourevent/presentation/bloc/yourevent_bloc.dart';
import 'package:tribe/features/user/yourevent/presentation/widget/ordercheckoutcard.dart';
import 'package:tribe/features/user/yourevent/presentation/widget/ordersummarycard.dart';
import 'package:tribe/features/user/yourevent/presentation/widget/orderticket.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/logger.dart';

class OrderSummaryView extends StatefulWidget {
  const OrderSummaryView({required this.eventId, super.key});
  final String eventId;

  @override
  State<OrderSummaryView> createState() => _OrderSummaryViewState();
}

class _OrderSummaryViewState extends State<OrderSummaryView> {
  final CardFormEditController _cardFormEditController = CardFormEditController();
  late CardFieldInputDetails? _cardDetails;
  late bool acceptTerms;
  late bool proceedToPayment;

  @override
  void initState() {
    super.initState();
    getOrderSummary();
    _cardDetails = null;
    acceptTerms = false;
    proceedToPayment = false;
  }

  @override
  void dispose() {
    super.dispose();
    _cardFormEditController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: BlocConsumer<YoureventBloc, YourEventState>(
        listener: (context, state) {
          if (proceedToPayment && (state.orderSummary?.total ?? 0) == 0) {
            setState(() {
              proceedToPayment = false;
              acceptTerms = false;
            });
          }
          if (state.status == YourEventStatus.purchaseTicketAppleSuccess) {
            UiHelpers.navigateToPage(
              context,
              RoutesName.orderCompletedRoute,
              pathParameters: {'paymentId': state.paymentModel?.paymentId ?? ''},
            );
          } else if (state.status == YourEventStatus.purchaseTicketAppleError) {
            if (state.errorMessage.startsWith('Please')) {
              UiHelpers.showToast(context, 'error', l10n.internetError);
            } else {
              UiHelpers.navigateToPage(context, RoutesName.orderFailureRoute);
            }
          } else if (state.status == YourEventStatus.purchaseTicketCardSuccess) {
            UiHelpers.navigateToPage(
              context,
              RoutesName.orderCompletedRoute,
              pathParameters: {'paymentId': state.paymentModel?.paymentId ?? ''},
            );
          } else if (state.status == YourEventStatus.purchaseTicketCardError) {
            if (state.errorMessage.startsWith('Please')) {
              UiHelpers.showToast(context, 'error', l10n.internetError);
            } else {
              UiHelpers.navigateToPage(context, RoutesName.orderFailureRoute);
            }
          } else if (state.status == YourEventStatus.purchaseTicketRsvpSuccess) {
            UiHelpers.goToPage(context, RoutesPath.yourEventsTab);
            context.read<YoureventBloc>().add(const GetUserEvent(status: 'all'));
            context.read<YoureventBloc>().add(const GetUserTickets());
          } else if (state.status == YourEventStatus.purchaseTicketRsvpError) {
            if (state.errorMessage.startsWith('Please')) {
              UiHelpers.showToast(context, 'error', l10n.internetError);
            } else {
              UiHelpers.navigateToPage(context, RoutesName.orderFailureRoute);
            }
          }
        },
        builder: (context, state) {
          if (state.status == YourEventStatus.getOrderSummaryLoading) {
            return const CustomLoading(title: '', subtitile: '');
          } else if (state.status == YourEventStatus.getOrderSummaryError) {
            if (state.errorMessage.startsWith('Please')) {
              return CustomInternetError(title: l10n.internetError, useBtn: true, onPressed: getOrderSummary);
            }
            return CustomErrorState(
              title: state.errorMessage,
              subtitile: 'Please try again',
              useBtn: true,
              onPressed: getOrderSummary,
            );
          }

          // Check conditions for enabling buttons
          final hasTickets = state.orderSummary?.tickets?.isNotEmpty ?? false;
          final totalNonZero = (state.orderSummary?.total ?? 0) > 0;
          final totalIsZero = (state.orderSummary?.total ?? 0) == 0;

          final isProceedEnabled = (hasTickets && totalNonZero) || totalIsZero;
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(15, 10, 15, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.orderSummary,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                AppSizes.h(26),
                OrderSummaryCard(
                  eventName: state.orderSummary?.event?.title ?? 'Event name',
                  eventDescription: state.orderSummary?.event?.description ?? 'Event description',
                  eventDate: UiHelpers.formatDateTime(state.orderSummary?.event?.date?.start ?? DateTime.now()),
                  eventAddress: state.orderSummary?.event?.address ?? 'Address',
                ),
                AppSizes.h(12),
                ListView.separated(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: state.orderSummary?.tickets?.length ?? 0,
                  separatorBuilder: (_, __) => AppSizes.h(12),
                  itemBuilder: (context, index) {
                    final data = state.orderSummary?.tickets?[index];
                    return OrderTicket(
                      ticketId: data?.id ?? '',
                      ticketType: data?.name ?? 'Regular',
                      ticketPrice: data?.price ?? 0,
                      ticketQuantity: data?.quantity ?? 0,
                      ticketDescription: data?.perks ?? 'This ticket is for the regular event',
                      ticketLimit: data?.purchaseLimit ?? 0,
                      isIncrementLoading: state.status == YourEventStatus.incrementTicketLoading,
                      isDecrementLoading: state.status == YourEventStatus.decrementTicketLoading,
                      onDecrement: (ticketMap) {
                        decrementTicketQuantity(widget.eventId, ticketMap);
                      },
                      onIncrement: (ticketMap) {
                        incrementTicketQuantity(widget.eventId, ticketMap);
                      },
                    );
                  },
                ),
                AppSizes.h(36),
                OrderCheckoutCard(
                  tickets: state.orderSummary?.tickets,
                  subtotal: state.orderSummary?.subtotal,
                  fees: state.orderSummary?.fees,
                  total: state.orderSummary?.total,
                  isLoading:
                      state.status == YourEventStatus.incrementTicketLoading ||
                      state.status == YourEventStatus.decrementTicketLoading,
                ),
                AppSizes.h(36),
                Row(
                  children: [
                    CustomCheckbox(
                      value: acceptTerms,
                      onChanged: (value) {
                        setState(() {
                          acceptTerms = value ?? false;
                        });
                      },
                    ),
                    AppSizes.w(8),
                    Text.rich(
                      TextSpan(
                        text: '${l10n.iAccept} ',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                        children: [
                          TextSpan(
                            text: l10n.termsOfService,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                AppSizes.h(36),

                if (totalIsZero)
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: 'Confirm RSVP',
                      textColor: AppColor.black,
                      backgroundColor: acceptTerms ? AppColor.white : AppColor.gray5,
                      onPressed: onConfirmRSVP,
                      isLoading: state.status == YourEventStatus.purchaseTicketRsvpLoading,
                    ),
                  )
                else if (proceedToPayment)
                  Column(
                    children: [
                      if (Platform.isIOS)
                        Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: CustomButton(
                                text: 'Pay with Apple Pay',
                                textColor: AppColor.white,
                                useApplePayBtn: true,
                                backgroundColor: Colors.white,
                                // onPressed: () {},
                                onPressed: () => onPay(type: PaymentType.applePay),
                                isLoading: state.status == YourEventStatus.purchaseTicketAppleLoading,
                              ),
                            ),
                            AppSizes.h(12),
                            Row(
                              children: [
                                const Expanded(child: CustomDivider(height: 2, color: AppColor.white)),
                                AppSizes.w(8),
                                Text(
                                  l10n.orPaywithCard,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                                ),
                                AppSizes.w(8),
                                const Expanded(child: CustomDivider(height: 2, color: AppColor.white)),
                              ],
                            ),
                            AppSizes.h(12),
                          ],
                        ),
                      CardFormField(
                        controller: _cardFormEditController,
                        onFocus: (focusedField) {
                          logger.i(focusedField);
                        },
                        style: CardFormStyle(
                          borderColor: AppColor.gray5,
                          borderWidth: 1,
                          borderRadius: 5,
                          textColor: AppColor.white,
                          placeholderColor: AppColor.gray5,
                        ),
                        onCardChanged: (cardDetails) {
                          setState(() {
                            _cardDetails = cardDetails;
                          });
                        },
                      ),
                      AppSizes.h(12),
                      SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          text: '${l10n.pay} ${state.orderSummary?.total?.toCurrency() ?? 0}',
                          textColor: AppColor.black,
                          backgroundColor: acceptTerms ? AppColor.white : AppColor.gray5,
                          onPressed: () => onPay(type: PaymentType.card),
                          isLoading: state.status == YourEventStatus.purchaseTicketCardLoading,
                        ),
                      ),
                    ],
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: l10n.proceedToPayment,
                      textColor: AppColor.black,
                      backgroundColor: isProceedEnabled ? AppColor.white : AppColor.gray5,
                      onPressed: () => onProccedToPayment(
                        isProceedEnabled: isProceedEnabled,
                        totalNonZero: totalNonZero,
                        amount: state.orderSummary?.total ?? 0,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> onPay({required PaymentType type}) async {
    if (acceptTerms && proceedToPayment) {
      if (type == PaymentType.applePay) {
        context.read<YoureventBloc>().add(
          PurchaseTicketApple(
            eventid: widget.eventId,
            ticketQuantities: getTicketQuantitiesMap(context.read<YoureventBloc>().state),
            type: type,
          ),
        );
      } else if (type == PaymentType.card) {
        if (_cardDetails != null && _cardDetails!.complete) {
          context.read<YoureventBloc>().add(
            PurchaseTicketCard(
              eventid: widget.eventId,
              ticketQuantities: getTicketQuantitiesMap(context.read<YoureventBloc>().state),
              type: type,
            ),
          );
        }
      }
    } else {
      UiHelpers.showToast(context, 'error', 'Please accept the Terms of Service.');
    }
  }

  void onConfirmRSVP() {
    if (acceptTerms) {
      context.read<YoureventBloc>().add(PurchaseTicketRsvp(eventid: widget.eventId, type: PaymentType.rsvp));
    } else {
      UiHelpers.showToast(context, 'error', 'Please accept the Terms of Service.');
    }
  }

  void onProccedToPayment({required bool isProceedEnabled, required bool totalNonZero, required int amount}) {
    if (isProceedEnabled) {
      if (acceptTerms) {
        setState(() {
          proceedToPayment = true;
        });
      } else {
        UiHelpers.showToast(context, 'error', 'Please accept the Terms of Service.');
      }
    } else {
      UiHelpers.showToast(
        context,
        'error',
        totalNonZero ? 'Please select at least one ticket to proceed.' : 'Total order must be higher than \$$amount ',
      );
    }
  }

  void getOrderSummary() {
    context.read<YoureventBloc>().add(GetOrderSummary(eventId: widget.eventId));
  }

  void incrementTicketQuantity(String eventId, Map<String, int> ticketMap) {
    final currentState = context.read<YoureventBloc>().state;
    final updatedMap = getTicketQuantitiesMap(currentState);
    ticketMap.forEach((ticketId, quantity) {
      updatedMap[ticketId] = quantity;
    });
    context.read<YoureventBloc>().add(IncrementTicket(eventId: eventId, ticketQuantities: updatedMap));
  }

  void decrementTicketQuantity(String eventId, Map<String, int> ticketMap) {
    final currentState = context.read<YoureventBloc>().state;
    final updatedMap = getTicketQuantitiesMap(currentState);
    ticketMap.forEach((ticketId, quantity) {
      updatedMap[ticketId] = quantity;
    });
    context.read<YoureventBloc>().add(DecrementTicket(eventId: eventId, ticketQuantities: updatedMap));
  }

  Map<String, int> getTicketQuantitiesMap(YourEventState state) {
    final ticketQuantities = <String, int>{};
    state.orderSummary?.tickets?.forEach((ticket) {
      ticketQuantities[ticket.id ?? ''] = ticket.quantity ?? 0;
    });
    return ticketQuantities;
  }
}
