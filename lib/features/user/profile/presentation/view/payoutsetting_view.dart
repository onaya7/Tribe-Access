import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customloading.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/shared/loading/presentation/cubit/loading_cubit.dart';
import 'package:tribe/features/user/profile/presentation/cubit/connectexistingstripe_cubit.dart';
import 'package:tribe/features/user/profile/presentation/cubit/connecttostripe_cubit.dart';
import 'package:tribe/features/user/profile/presentation/cubit/disconnectfromstripe_cubit.dart';
import 'package:tribe/features/user/profile/presentation/cubit/getstripeonboarding_cubit.dart';

class PayoutsettingView extends StatefulWidget {
  const PayoutsettingView({super.key});

  @override
  State<PayoutsettingView> createState() => _PayoutsettingViewState();
}

class _PayoutsettingViewState extends State<PayoutsettingView> {
  @override
  void initState() {
    super.initState();
    context.read<GetstripeonboardingCubit>().getStripeOnboardingStatus();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(
        title: Text(
          'Payout Settings',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white),
        ),
      ),

      body: MultiBlocListener(
        listeners: [
          BlocListener<ConnecttostripeCubit, ConnecttostripeState>(
            listener: (context, state) {
              state.maybeWhen(
                loading: () => context.read<LoadingCubit>().show(),
                orElse: () => context.read<LoadingCubit>().hide(),
                loaded: (url) {
                  context.read<LoadingCubit>().hide();
                  UiHelpers.launchURLtoExternalApplication(url);
                },
                error: (message) {
                  context.read<LoadingCubit>().hide();
                  UiHelpers.showToast(context, 'error', message);
                },
              );
            },
          ),

          BlocListener<ConnectexistingstripeCubit, ConnectexistingstripeState>(
            listener: (context, state) {
              state.maybeWhen(
                loading: () => context.read<LoadingCubit>().show(),
                orElse: () => context.read<LoadingCubit>().hide(),
                loaded: (url) {
                  context.read<LoadingCubit>().hide();
                  UiHelpers.launchURLtoExternalApplication(url);
                },
                error: (message) {
                  context.read<LoadingCubit>().hide();
                  UiHelpers.showToast(context, 'error', message);
                },
              );
            },
          ),

          BlocListener<DisconnectfromstripeCubit, DisconnectfromstripeState>(
            listener: (context, state) {
              state.maybeWhen(
                loading: () => context.read<LoadingCubit>().show(),
                orElse: () => context.read<LoadingCubit>().hide(),
                loaded: (url) {
                  context.read<LoadingCubit>().hide();
                  UiHelpers.showToast(context, 'success', 'Successfully Unlinked from Stripe');
                },
                error: (message) {
                  context.read<LoadingCubit>().hide();
                  UiHelpers.showToast(context, 'error', message);
                },
              );
            },
          ),

          BlocListener<GetstripeonboardingCubit, GetstripeonboardingState>(
            listener: (context, state) {
              state.maybeWhen(
                orElse: () => null,
                error: (message) {
                  UiHelpers.showToast(context, 'error', message);
                },
              );
            },
          ),
        ],
        child: BlocBuilder<GetstripeonboardingCubit, GetstripeonboardingState>(
          builder: (context, state) {
            return state.maybeWhen(
              orElse: CustomLoading.new,
              loading: CustomLoading.new,
              loaded: (status) {
                return PayoutContent(status: status);
              },
              error: (message) => const PayoutContent(status: false),
            );
          },
        ),
      ),
    );
  }
}

class PayoutButton extends StatelessWidget {
  const PayoutButton({required this.title, required this.onPressed, super.key});
  final String title;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      onPressed: onPressed,
      child: Text(title),
    );
  }
}

class PayoutContent extends StatelessWidget {
  const PayoutContent({super.key, this.status});
  final bool? status;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (status ?? false)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PayoutButton(
                  title: 'Unlink Stripe Account',
                  onPressed: () => context.read<DisconnectfromstripeCubit>().disconnectFromStripe(),
                ),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PayoutButton(
                  title: 'New to Stripe',
                  onPressed: () => context.read<ConnecttostripeCubit>().connectToStripe(),
                ),
                AppSizes.h(16),
                PayoutButton(
                  title: 'Connect Existing Stripe Account',
                  onPressed: () => context.read<ConnectexistingstripeCubit>().connectExistingStripe(),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
