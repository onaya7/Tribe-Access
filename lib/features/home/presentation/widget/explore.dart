import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/home/presentation/widget/homeeventcard.dart';
import 'package:tribe/gen/assets.gen.dart';

class Explore extends StatefulWidget {
  const Explore({
    required this.setHeaderVisibility,
    super.key,
  });

  final void Function({required bool isVisible}) setHeaderVisibility;

  @override
  State<Explore> createState() => _ExploreState();
}

class _ExploreState extends State<Explore> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    final isScrolled = _scrollController.position.pixels > 50;
    widget.setHeaderVisibility(isVisible: !isScrolled);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: _scrollController,
      itemCount: eventsList.length,
      separatorBuilder: (context, index) => AppSizes.h(16),
      itemBuilder: (context, index) {
        final event = eventsList[index];
        return HomeEventCard(
          imageUrls: event.imageUrls,
          hostName: event.hostName,
          address: event.address,
          date: event.date,
          eventName: event.eventName,
          eventDescription: event.eventDescription,
          onAttend: () {},
          onMoreInfo: () {},
          onShare: () {},
        );
      },
    );
  }
}

final eventsList = [
  EventModel(
    hostName: 'Host Name',
    address: 'Address',
    date: DateTime.now(),
    eventName: 'Event Name',
    eventDescription: 'Event Description',
    imageUrls: [
      Assets.images.onboarding1.path,
    ],
  ),
  EventModel(
    hostName: 'Host Name',
    address: 'Address',
    date: DateTime.now(),
    eventName: 'Event Name',
    eventDescription: 'Event Description',
    imageUrls: [
      Assets.images.img4.path,
      Assets.images.img1.path,
      Assets.images.img7.path,
    ],
  ),
  EventModel(
    hostName: 'Host Name',
    address: 'Address',
    date: DateTime.now(),
    eventName: 'Event Name',
    eventDescription: 'Event Description',
    imageUrls: [
      Assets.images.img4.path,
      Assets.images.img1.path,
      Assets.images.img7.path,
    ],
  ),
  EventModel(
    hostName: 'Host Name',
    address: 'Address',
    date: DateTime.now(),
    eventName: 'Event Name',
    eventDescription: 'Event Description',
    imageUrls: [
      Assets.images.img4.path,
      Assets.images.img1.path,
      Assets.images.img7.path,
    ],
  ),
  EventModel(
    hostName: 'Host Name',
    address: 'Address',
    date: DateTime.now(),
    eventName: 'Event Name',
    eventDescription: 'Event Description',
    imageUrls: [
      Assets.images.img1.path,
      Assets.images.img7.path,
    ],
  ),
];

class EventModel {
  EventModel({
    required this.hostName,
    required this.address,
    required this.date,
    required this.eventName,
    required this.eventDescription,
    required this.imageUrls,
  });
  final String hostName;
  final String address;
  final DateTime date;
  final String eventName;
  final String eventDescription;
  final List<String> imageUrls;
}
