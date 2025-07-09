import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/extensions/int_extension.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/gen/assets.gen.dart';

class OrderTicket extends StatefulWidget {
  const OrderTicket({
    required this.ticketId,
    required this.ticketType,
    required this.ticketPrice,
    required this.ticketQuantity,
    required this.ticketDescription,
    required this.ticketLimit,
    required this.onDecrement,
    required this.onIncrement,
    this.isIncrementLoading = false,
    this.isDecrementLoading = false,
    super.key,
  });
  final String ticketId;
  final String ticketType;
  final int ticketPrice;
  final int ticketQuantity;
  final String ticketDescription;
  final int ticketLimit;
  final bool isIncrementLoading;
  final bool isDecrementLoading;
  final void Function(Map<String, int>) onDecrement;
  final void Function(Map<String, int>) onIncrement;

  @override
  State<OrderTicket> createState() => _OrderTicketState();
}

class _OrderTicketState extends State<OrderTicket> {
  late int _quantity;

  @override
  void initState() {
    super.initState();
    _quantity = widget.ticketQuantity;
  }

  @override
  Widget build(BuildContext context) {
    // final isEnabled = _quantity < (widget.ticketLimit);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(color: AppColor.borderColor, borderRadius: BorderRadius.circular(10)),
      width: AppSizes.screenWidth(context),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${widget.ticketType} - ${widget.ticketPrice.toCurrency()} ',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                AppSizes.h(8),
                Text(
                  widget.ticketDescription,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  GestureDetector(
                    onTap: widget.isDecrementLoading
                        ? null
                        : () {
                            if (_quantity > 0) {
                              setState(() {
                                _quantity--;
                              });
                              widget.onDecrement(
                                {widget.ticketId: _quantity},
                              );
                            }
                          },
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: const BoxDecoration(color: AppColor.white, shape: BoxShape.circle),
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        Assets.icons.minus.path,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
              AppSizes.w(8),
              Text(
                '$_quantity',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              AppSizes.w(8),
              Column(
                children: [
                  GestureDetector(
                    onTap: widget.isIncrementLoading
                        ? null
                        : () {
                            if (_quantity < widget.ticketLimit) {
                              setState(() {
                                _quantity++;
                              });
                              widget.onIncrement(
                                {widget.ticketId: _quantity},
                              );
                            } else {
                              UiHelpers.showToast(context, 'error', 'You have reached the maximum limit of tickets');
                            }
                          },
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: (_quantity < widget.ticketLimit) ? AppColor.white : AppColor.white.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        Assets.icons.plus.path,
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          (_quantity < widget.ticketLimit) ? AppColor.black : AppColor.black.withOpacity(0.5),
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
