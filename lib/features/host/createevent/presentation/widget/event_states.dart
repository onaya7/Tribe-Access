import 'package:flutter/material.dart';
import 'package:tribe/config/navigators/routes_path.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/gen/assets.gen.dart';

class EventState extends StatelessWidget {
  const EventState({required this.status, required this.id, super.key});
  final EventStatus status;
  final String id;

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
                  _getIconPath(),
                  AppSizes.h(32),
                  Text(
                    _getBodyTitle(),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  AppSizes.h(10),
                  SizedBox(
                    width: 313,
                    child: Text(
                      _getBodyDesc(),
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

  Widget _getIconPath() {
    return switch (status) {
      EventStatus.created => Assets.icons.tickCircle.svg(),
      EventStatus.failed => Assets.icons.location.svg(),
      EventStatus.edited => Assets.icons.tickCircle.svg(),
      EventStatus.editFailed => Assets.icons.location.svg(),
      _ => Assets.icons.location.svg(),
    };
  }

  String _getBodyTitle() {
    return switch (status) {
      EventStatus.created => 'Event Created Successfully!',
      EventStatus.failed => 'Event Creation Failed',
      EventStatus.edited => 'Event Updated Successfully',
      EventStatus.editFailed => 'Update Failed',
      _ => 'Event Creation Failed',
    };
  }

  String _getBodyDesc() {
    return switch (status) {
      EventStatus.created =>
        'Your event is live on Tribe! You’re all set to welcome your guests, track RSVPs, and share your event link. Let the experience begin.',
      EventStatus.failed =>
        'Something went wrong while setting up your event. Please check your details and try again, or come back later when things are stable.',
      EventStatus.edited =>
        'Your event has been successfully updated. All changes are live, and your guests have been notified of the updates.',
      EventStatus.editFailed =>
        'There was an issue updating your event. Please review the changes you made and try again, or contact support if the problem persists.',
      _ =>
        'Something went wrong while setting up your event. Please check your details and try again, or come back later when things are stable.',
    };
  }
}

enum EventStatus { created, failed, edited, editFailed }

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
