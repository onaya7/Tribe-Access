import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_circularavatar.dart';
import 'package:tribe/core/components/custom_errorstate.dart';
import 'package:tribe/core/components/custom_interneterror.dart';
import 'package:tribe/core/components/custom_refreshindicator.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customloading.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/map_helpers.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/user/home/presentation/widget/homeimagewrapper.dart';
import 'package:tribe/features/user/yourevent/presentation/bloc/yourevent_bloc.dart';
import 'package:tribe/features/user/yourevent/presentation/widget/eventdetailscard.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/logger.dart';

class EventDetailsView extends StatefulWidget {
  const EventDetailsView({required this.eventId, super.key});
  final String eventId;

  @override
  State<EventDetailsView> createState() => _EventDetailsViewState();
}

class _EventDetailsViewState extends State<EventDetailsView> {
  late bool isEventSaved;

  @override
  void initState() {
    super.initState();
    isEventSaved = false;
    getEventDetails();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: BlocConsumer<YoureventBloc, YourEventState>(
        listener: (context, state) {
          if (state.status == YourEventStatus.getEventDetailsError) {
            if (state.errorMessage.startsWith('Please')) {
              UiHelpers.showToast(context, 'error', l10n.internetError);
            } else {
              UiHelpers.showToast(context, 'error', 'Error getting event details');
            }
          } else if (state.status == YourEventStatus.getEventDetailsSuccess) {
            setState(() => isEventSaved = state.eventDetails?.saved ?? false);
          } else if (state.status == YourEventStatus.saveEventSuccess) {
            setState(() => isEventSaved = true);
          } else if (state.status == YourEventStatus.saveEventError) {
            UiHelpers.showToast(context, 'error', 'Error saving event');
          } else if (state.status == YourEventStatus.unSaveEventSuccess) {
            setState(() => isEventSaved = false);
          } else if (state.status == YourEventStatus.unSaveEventError) {
            UiHelpers.showToast(context, 'error', 'Error unsaving event');
          }
        },
        builder: (context, state) {
          if (state.status == YourEventStatus.getEventDetailsLoading) {
            return const CustomLoading(title: '', subtitile: '');
          } else if (state.status == YourEventStatus.getEventDetailsError) {
            if (state.errorMessage.startsWith('Please')) {
              UiHelpers.showToast(context, 'error', l10n.internetError);
            } else {
              if (state.errorMessage.startsWith('Please')) {
                return CustomInternetError(title: l10n.internetError, useBtn: true, onPressed: getEventDetails);
              } else {
                return CustomErrorState(
                  title: 'Error getting event details',
                  subtitile: 'Please try again',
                  useBtn: true,
                  onPressed: getEventDetails,
                );
              }
            }
          }
          return CustomRefreshIndicator(
            onRefresh: () async {
              getEventDetails();
              try {
                await context.read<YoureventBloc>().stream.firstWhere(
                  (state) => state.status == YourEventStatus.getEventDetailsSuccess,
                );
              } catch (e) {
                logger.e(e);
              }
            },
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EventDetailsCard(
                      imageUrls: state.eventDetails?.event?.imageUrls ?? [],
                      eventName: state.eventDetails?.event?.title ?? '',
                    ),
                    AppSizes.h(36),
                    Row(
                      children: [
                        SizedBox(
                          width: 96,
                          height: 36,
                          child: CustomButton(
                            text: isEventSaved ? l10n.saved : l10n.save,
                            textSize: 14,
                            textColor: isEventSaved ? AppColor.black : AppColor.white,
                            hasLeadingIcon: true,
                            borderRadius: 8,
                            leadingIconPath: isEventSaved ? Assets.icons.bookmark2.path : Assets.icons.bookmark.path,
                            leadingIconColor: isEventSaved ? AppColor.black : AppColor.white,
                            backgroundColor: isEventSaved ? AppColor.white : AppColor.black,
                            onPressed: () => isEventSaved
                                ? context.read<YoureventBloc>().add(UnSaveEvent(eventId: widget.eventId))
                                : context.read<YoureventBloc>().add(SaveEvent(eventId: widget.eventId)),
                            isLoading:
                                state.status == YourEventStatus.saveEventLoading ||
                                state.status == YourEventStatus.unSaveEventLoading,
                          ),
                        ),
                        AppSizes.w(10),
                        SizedBox(
                          width: 96,
                          height: 36,
                          child: CustomButton(
                            text: l10n.attend,
                            textSize: 14,
                            textColor: AppColor.black,
                            borderRadius: 8,
                            backgroundColor: AppColor.white,
                            onPressed: () => UiHelpers.navigateToPage(
                              context,
                              RoutesName.orderSummaryRoute,
                              pathParameters: {'eventId': widget.eventId},
                            ),
                          ),
                        ),
                        AppSizes.w(10),
                        CustomRipple(
                          onTap: () => UiHelpers.onShareWithResult(
                            context,
                            uri: 'https://wetribe.io/app/event/${widget.eventId}',
                          ),
                          borderRadius: 100,
                          child: Container(
                            height: 36,
                            width: 36,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            alignment: Alignment.center,
                            child: Assets.icons.share2.svg(),
                          ),
                        ),
                      ],
                    ),
                    AppSizes.h(32),
                    Text(
                      l10n.eventInfo,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                    AppSizes.h(16),
                    Text(
                      state.eventDetails?.event?.description ?? '',
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall?.copyWith(fontSize: 14, fontWeight: FontWeight.w400),
                    ),
                    if (state.eventDetails?.event?.isExternalEvent == false)
                      Padding(
                        padding: const EdgeInsets.only(top: 30, bottom: 32),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.host,
                              style: Theme.of(
                                context,
                              ).textTheme.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                            ),
                            AppSizes.h(20),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppColor.borderColor,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: AppColor.grey100),
                              ),
                              child: Row(
                                children: [
                                  CustomCircularAvatar(
                                    imageUrl: state.eventDetails?.event?.hostImage ?? '',
                                    radius: 16,
                                    iconSize: 12,
                                  ),
                                  AppSizes.w(8),
                                  Text(
                                    state.eventDetails?.event?.hostname ?? '',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleSmall?.copyWith(fontSize: 14, fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      AppSizes.h(32),
                    Text(
                      l10n.location,
                      style: Theme.of(
                        context,
                      ).textTheme.titleLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                    AppSizes.h(16),
                    Text(
                      state.eventDetails?.event?.location?.address ?? '',
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall?.copyWith(fontSize: 14, fontWeight: FontWeight.w400),
                    ),
                    AppSizes.h(12),
                    InkWell(
                      onTap: () {
                        MapHelpers.navigateWithMapLauncher(
                          destLat: state.eventDetails?.event?.location?.coordinates?.first ?? 0,
                          destLng: state.eventDetails?.event?.location?.coordinates?.last ?? 0.0,
                          title: state.eventDetails?.event?.title ?? '',
                        );
                      },
                      child: HomeImageWrapper(
                        imageUrl: UiHelpers.mapSnapshotUrl(
                          state.eventDetails?.event?.location?.coordinates?.first ?? 0.0,
                          state.eventDetails?.event?.location?.coordinates?.last ?? 0.0,
                        ),
                        width: double.infinity,
                        height: 200,
                      ),
                    ),
                    AppSizes.h(28),
                    GestureDetector(
                      onTap: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Assets.icons.flag.svg(),
                          AppSizes.w(8),
                          Text(
                            l10n.reportAnIssue,
                            style: Theme.of(
                              context,
                            ).textTheme.titleSmall?.copyWith(fontSize: 14, fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                    ),
                  ].animate(interval: 100.ms).fade(duration: 100.ms),
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: isEventSaved
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
                child: SizedBox(
                  width: double.infinity,
                  height: 36,
                  child: CustomButton(
                    text: "You're Going!",
                    hasLeadingIcon: true,
                    leadingIconPath: Assets.icons.checkCircled.path,
                    textColor: AppColor.gray12,
                    backgroundColor: AppColor.gray5,
                    onPressed: () {},
                  ),
                ),
              ).animate().flip(duration: 100.ms, delay: 500.ms),
            )
          : const SizedBox.shrink(),
    );
  }

  void getEventDetails() {
    context.read<YoureventBloc>().add(GetEventDetails(eventId: widget.eventId));
  }
}
