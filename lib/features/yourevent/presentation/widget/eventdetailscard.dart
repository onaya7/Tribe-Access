import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/features/home/presentation/widget/homeimagewrapper.dart';
import 'package:tribe/features/home/presentation/widget/imagelistindicator.dart';
import 'package:tribe/gen/assets.gen.dart';

class EventDetailsCard extends StatefulWidget {
  const EventDetailsCard({
    required this.imageUrls,
    required this.eventName,
    super.key,
  });

  final List<String> imageUrls;

  final String eventName;

  @override
  EventDetailsCardState createState() => EventDetailsCardState();
}

class EventDetailsCardState extends State<EventDetailsCard> {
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
      children: [
        _buildImageCard(),
        _buildEventCardDetails(context),
      ],
    );
  }

  Widget _buildImageCard() {
    final imageUrls =
        widget.imageUrls.isEmpty ? ['https://static.thenounproject.com/png/2932881-200.png'] : widget.imageUrls;
    return Container(
      height: 484,
      width: double.infinity,
      decoration: BoxDecoration(
        // border: Border.all(color: AppColor.gray10.withOpacity(0.5), width: 1.5),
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
                return HomeImageWrapper(imageUrl: imageUrls[index], width: double.infinity, height: 484);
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
    return GestureDetector(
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
            const Row(),
            if (widget.imageUrls.length > 1)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomRipple(
                    onTap: () => _previousImage(),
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
                    onTap: () => _nextImage(),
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
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
