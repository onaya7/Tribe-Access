import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_bottomsheet.dart';
import 'package:tribe/core/components/custom_refreshindicator.dart';
import 'package:tribe/core/components/customloading.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/gettickets_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/widget/createticket_bs.dart';
import 'package:tribe/features/host/createevent/presentation/widget/event_states.dart';
import 'package:tribe/features/host/createevent/presentation/widget/tickettile.dart';
import 'package:tribe/features/user/yourevent/data/models/paidticket_model.dart';
import 'package:tribe/utils/logger.dart';

class EventStep3 extends StatefulWidget {
  const EventStep3({required this.formCompleted, super.key});
  final void Function({required bool isCompleted}) formCompleted;

  @override
  State<EventStep3> createState() => _EventStep3State();
}

class _EventStep3State extends State<EventStep3> {
  @override
  void initState() {
    super.initState();
    context.read<GetticketsCubit>().getUserTickets();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GetticketsCubit, GetticketsState>(
      listener: (context, state) {
        state.maybeWhen(orElse: () {}, success: (data) {
          widget.formCompleted(isCompleted: true);
        }, error: (message, data) => UiHelpers.showToast(context, 'error', message));
      },
      builder: (context, state) {
        return state.maybeWhen(
          orElse: () => const CustomLoading(subtitile: 'Please wait while we get your tickets'),
          success: _buildBody,
          error: (message, data) => _buildBody(data),
        );
      },
    );
  }

  Widget _buildBody(List<PaidTicket> data) {
    if (data.isEmpty) {
      return const NoTicketsState();
    }
    return CustomRefreshIndicator(
      onRefresh: () async {
        await context.read<GetticketsCubit>().getUserTickets();
      },
      child: ListView(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Tickets*',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              GestureDetector(
                onTap: () =>
                    CustomBottomSheet.show(context, title: 'Add New Ticket', child: const CreateTicketBottomSheet()),
                child: const Icon(Icons.add_circle_outline, color: AppColor.white, size: 18),
              ),
            ],
          ),
          AppSizes.h(10),
          ListView.separated(
            itemCount: data.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (context, index) => AppSizes.h(10),
            itemBuilder: (context, index) {
              final ticket = data[index];
              return TicketTile(
                title: ticket.ticketId?.name ?? 'N/A',
                price: ticket.ticketId?.price ?? 0,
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
          // AppSizes.h(20),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Text(
          //       'Promo Code',
          //       style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
          //     ),
          //     GestureDetector(
          //       onTap: () {},
          //       child: const Icon(Icons.add_circle_outline, color: AppColor.white, size: 18),
          //     ),
          //   ],
          // ),
          // AppSizes.h(20),
          // ListView.separated(
          //   itemCount: 3,
          //   shrinkWrap: true,
          //   physics: const NeverScrollableScrollPhysics(),
          //   separatorBuilder: (context, index) => AppSizes.h(10),
          //   itemBuilder: (context, index) {
          //     return TicketTile(
          //       title: 'Default Promo Code',
          //       price: '10% Off',
          //       onEdit: () {
          //         logger.i('Edit ticket tapped');
          //       },
          //       onDuplicate: () {
          //         logger.i('Duplicate ticket tapped');
          //       },
          //       onDelete: () {
          //         logger.i('Delete ticket tapped');
          //       },
          //     );
          //   },
          // ),
        ],
      ),
    );
  }
}
