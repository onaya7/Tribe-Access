import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_refreshindicator.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customloading.dart';
import 'package:tribe/core/components/customstate_widgets.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/extensions/int_extension.dart';
import 'package:tribe/features/user/profile/presentation/cubit/getuserpayouts_cubit.dart';

class PayouthistoryView extends StatefulWidget {
  const PayouthistoryView({super.key});

  @override
  State<PayouthistoryView> createState() => _PayouthistoryViewState();
}

class _PayouthistoryViewState extends State<PayouthistoryView> {
  @override
  void initState() {
    super.initState();
    context.read<GetuserpayoutsCubit>().getUserPayouts();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(
        title: Text(
          'Payout History',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
        ),
      ),

      body: BlocBuilder<GetuserpayoutsCubit, GetuserpayoutsState>(
        builder: (context, state) {
          return state.maybeWhen(
            orElse: CustomLoading.new,
            loading: CustomLoading.new,
            loaded: (data) {
              if (data.isEmpty) {
                return Column(
                  children: [
                    Expanded(
                      child: SizedBox(
                        width: double.infinity,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.history, size: 50, color: AppColor.gray1),
                            const SizedBox(height: 16),
                            const Text('No payout history found', style: TextStyle(fontSize: 16)),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }
              return CustomRefreshIndicator(
                onRefresh: () => context.read<GetuserpayoutsCubit>().getUserPayouts(),
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  separatorBuilder: (context, index) => const Divider(),
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final payout = data[index];
                    final amount = payout.amount?.toCurrency();
                    final arrivalDate = payout.arrivalDate?.toFormattedDateTime() ?? 'N/A';
                    final createdDate = payout.created?.toFormattedDateTime() ?? 'N/A';
                    final currency = payout.currency ?? 'N/A';
                    final status = payout.status ?? 'N/A';
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        'Amount: $amount $currency',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColor.white),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Created Date: $createdDate',
                            style: TextStyle(fontSize: 14, color: AppColor.white.withValues(alpha: 0.8)),
                          ),
                          Text(
                            'Arrival Date: $arrivalDate',
                            style: TextStyle(fontSize: 14, color: AppColor.white.withValues(alpha: 0.8)),
                          ),
                          Text(
                            'Status: $status',
                            style: TextStyle(fontSize: 14, color: AppColor.white.withValues(alpha: 0.8)),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            },
            error: (message) =>
                ErrorStateWidget(message: message, onRetry: () => context.read<GetuserpayoutsCubit>().getUserPayouts()),
          );
        },
      ),
    );
  }
}
