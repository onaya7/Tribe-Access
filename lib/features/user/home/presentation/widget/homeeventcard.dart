import 'package:flutter/material.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_circularavatar.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/user/home/presentation/widget/homeimagewrapper.dart';
import 'package:tribe/features/user/home/presentation/widget/imagelistindicator.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';

class HomeEventCard extends StatefulWidget {
  const HomeEventCard({
    required this.imageUrls,
    required this.hostImage,
    required this.hostName,
    required this.address,
    required this.date,
    required this.eventName,
    required this.eventDescription,
    required this.eventId,
    super.key,
  });

  final List<String> imageUrls;
  final String hostImage;
  final String hostName;
  final String address;
  final DateTime date;
  final String eventName;
  final String eventDescription;
  final String eventId;

  @override
  HomeEventCardState createState() => HomeEventCardState();
}

class HomeEventCardState extends State<HomeEventCard> {
  int _currentIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextImage() {
    if (_currentIndex < widget.imageUrls.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousImage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [_buildImageCard(), _buildEventCardDetails(context)],
    );
  }

  Widget _buildImageCard() {
    final imageUrls = widget.imageUrls.isEmpty
        ? ['https://static.thenounproject.com/png/2932881-200.png']
        : widget.imageUrls;
    return Container(
      height: 484,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: PageView.builder(
              itemCount: imageUrls.length,
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return HomeImageWrapper(
                  imageUrl: imageUrls[index],
                  width: double.infinity,
                  height: 484,
                );
              },
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(19),
              child: Assets.images.gradientTop.image(
                height: 350,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(19),
              child: Assets.images.gradientBottom.image(
                height: 355,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventCardDetails(BuildContext context) {
    final l10n = context.l10n;
    return GestureDetector(
      onTap: () => UiHelpers.navigateToPage(
        context,
        RoutesName.eventDetailsRoute,
        pathParameters: {'eventId': widget.eventId},
      ),
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity! > 0) {
          _previousImage();
        } else {
          _nextImage();
        }
      },
      child: Container(
        height: 484,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CustomCircularAvatar(
                  imageUrl: widget.hostImage,
                  radius: 25,
                  iconSize: 22,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.hostName,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${widget.address} • ${UiHelpers.formatDateToMMDD(widget.date)}',
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (widget.imageUrls.length > 1)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomRipple(
                    onTap: _previousImage,
                    borderRadius: 100,
                    color: AppColor.black,
                    child: Container(
                      height: 35,
                      width: 35,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: const Icon(
                        Icons.chevron_left,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                  ),
                  CustomRipple(
                    onTap: _nextImage,
                    borderRadius: 100,
                    color: AppColor.black,
                    child: Container(
                      height: 35,
                      width: 35,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: const Icon(
                        Icons.chevron_right,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                  ),
                ],
              ),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget.imageUrls.length > 1)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: ImageListIndicator(
                                currentIndex: _currentIndex,
                                itemCount: widget.imageUrls.length,
                              ),
                            ),
                          ],
                        ),
                      Text(
                        widget.eventName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      AppSizes.h(5),
                      SizedBox(
                        width: 80,
                        child: Text(
                          widget.eventDescription,
                          maxLines: 1,
                          textWidthBasis: TextWidthBasis.parent,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                                overflow: TextOverflow.ellipsis,
                              ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: 96,
                                height: 36,
                                child: CustomButton(
                                  text: l10n.attend,
                                  textSize: 14,
                                  textColor: AppColor.white,
                                  hasLeadingIcon: true,
                                  leadingIconPath: Assets.icons.bookmark.path,
                                  leadingIconColor: AppColor.white,
                                  backgroundColor: AppColor.black,
                                  borderColor: AppColor.gray10.withValues(
                                    alpha: 0.5,
                                  ),
                                  onPressed: () => UiHelpers.navigateToPage(
                                    context,
                                    RoutesName.orderSummaryRoute,
                                    pathParameters: {'eventId': widget.eventId},
                                  ),
                                ),
                              ),
                              AppSizes.w(8),
                              SizedBox(
                                width: 96,
                                height: 36,
                                child: CustomButton(
                                  text: l10n.moreInfo,
                                  textSize: 14,
                                  textColor: AppColor.black,
                                  leadingIconColor: AppColor.white,
                                  backgroundColor: Colors.white,
                                  onPressed: () => UiHelpers.navigateToPage(
                                    context,
                                    RoutesName.eventDetailsRoute,
                                    pathParameters: {'eventId': widget.eventId},
                                  ),
                                ),
                              ),
                            ],
                          ),
                          CustomRipple(
                            onTap: () => UiHelpers.onShareWithResult(
                              context,
                              uri:
                                  'https://wetribe.io/app/event/${widget.eventId}',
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
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
