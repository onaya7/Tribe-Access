import 'package:flutter/material.dart';
import 'package:tribe/config/navigators/routes_path.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/gen/assets.gen.dart';

class EventState extends StatelessWidget {
  const EventState({this.status = EventStatus.failed, this.id = 'ji0020', super.key});
  final EventStatus? status;
  final String? id;

  @override
  Widget build(BuildContext context) {
    const displayLink = 'www.wetribe.io';
    final realEventLink = 'https://wetribe.io/app/event/$id';
    return CustomScaffold(
      body: Container(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        decoration: BoxDecoration(
          image: DecorationImage(image: Assets.images.backgroundGlow.image().image, fit: BoxFit.cover),
        ),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ...[
                    if (status == EventStatus.created) Assets.icons.tickCircle.svg() else Assets.icons.location.svg(),
                  ],
                  AppSizes.h(32),
                  Text(
                    status == EventStatus.created ? 'Event Created Successfully!' : 'Event Creation Failed',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  AppSizes.h(10),
                  SizedBox(
                    width: 313,
                    child: Text(
                      status == EventStatus.created
                          ? 'Your event is live on Tribe! You’re all set to welcome your guests, track RSVPs, and share your event link. Let the experience begin.'
                          : 'Something went wrong while setting up your event. Please check your details and try again, or come back later when things are stable.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColor.grey300, fontSize: 14),
                    ),
                  ),
                  AppSizes.h(32),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          height: 36,
                          text: 'Share Event',
                          onPressed: () => UiHelpers.onShareWithResult(
                            context,
                            uri: realEventLink,
                            text: displayLink,
                            subject: 'Join my event on Tribe!',
                          ),
                          borderRadius: 8,
                          hasLeadingIcon: true,
                          leadingIconPath: Assets.icons.share2.path,
                          leadingIconColor: AppColor.white,
                          backgroundColor: AppColor.green100,
                          textColor: AppColor.white,
                          textFontWeight: FontWeight.w600,
                        ),
                      ),
                      AppSizes.w(10),
                      Expanded(
                        child: CustomButton(
                          height: 36,
                          text: 'Copy Link',
                          onPressed: () => UiHelpers.onCopyToClipboard(context, realEventLink),
                          borderRadius: 8,
                          hasLeadingIcon: true,
                          leadingIconPath: Assets.icons.share2.path,
                          leadingIconColor: AppColor.white,
                          backgroundColor: AppColor.green100,
                          textColor: AppColor.white,
                          textFontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: CustomButton(
                text: 'Done',
                onPressed: () => UiHelpers.goToPage(context, RoutesPath.hostCreateEventTab),
                textFontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum EventStatus { created, failed }

class NoTicketsState extends StatelessWidget {
  const NoTicketsState({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Assets.icons.ticketCircle.svg(),
              AppSizes.h(32),
              Text(
                'No Ticket & No Promo Code',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              AppSizes.h(10),
              Text(
                'Start by creating a ticket for your event. Once it’s live, you can add promo codes to reward your guests or\n drive more sales.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColor.grey300, fontSize: 14),
              ),
              AppSizes.h(14),
              Container(
                width: double.infinity,
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: CustomButton(
                  text: 'Create Ticket',
                  onPressed: () {},
                  backgroundColor: AppColor.gray12,
                  textColor: AppColor.white,
                  textFontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class NoPromoCodeState extends StatelessWidget {
  const NoPromoCodeState({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Assets.icons.promoCircle.svg(),
        AppSizes.h(10),
        Text(
          'No promo codes added',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        AppSizes.h(10),
        Text(
          'Promo codes are a great way to reward your guests or drive more sales by offering discounts on tickets.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColor.grey300, fontSize: 14),
        ),
      ],
    );
  }
}
