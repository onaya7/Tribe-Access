import 'package:tribe/features/radar/data/models/event_model.dart';
import 'package:tribe/gen/assets.gen.dart';

final events = [
  EventModel(
    date: DateTime.now(),
    events: [
      Events(
        imgUrl: Assets.images.img8.path,
        title: 'Event Happening Now',
        event: 'Webinar',
        venue: 'Online',
        hostImgUrl: Assets.images.img2.path,
        hostName: 'Google',
        eventTime: DateTime.now(),
      ),
      Events(
        imgUrl: Assets.images.img3.path,
        title: 'Event in 90 Minutes',
        event: 'Webinar',
        venue: 'Online',
        hostImgUrl: Assets.images.img4.path,
        hostName: 'Google',
        eventTime: DateTime.now().add(const Duration(minutes: 91)),
      ),
      Events(
        imgUrl: Assets.images.img5.path,
        title: 'Event in More Than 90 Minutes',
        event: 'Webinar',
        venue: 'Online',
        hostImgUrl: Assets.images.img6.path,
        hostName: 'Google',
        eventTime: DateTime.now().add(const Duration(minutes: 120)),
      ),
    ],
  ),
  EventModel(
    date: DateTime.now().subtract(const Duration(days: 1)),
    events: [
      Events(
        imgUrl: Assets.images.img6.path,
        title: 'Past Event 1',
        event: 'Webinar',
        venue: 'Online',
        hostImgUrl: Assets.images.img6.path,
        hostName: 'Google',
        eventTime: DateTime.now().add(const Duration(days: 1)),
      ),
      Events(
        imgUrl: Assets.images.img7.path,
        title: 'Past Event 2',
        event: 'Webinar',
        venue: 'Online',
        hostImgUrl: Assets.images.img6.path,
        hostName: 'Google',
        eventTime: DateTime.now().add(const Duration(days: 1, hours: 2)),
      ),
      Events(
        imgUrl: Assets.images.img8.path,
        title: 'Past Event 3',
        event: 'Webinar',
        venue: 'Online',
        hostImgUrl: Assets.images.img6.path,
        hostName: 'Google',
        eventTime: DateTime.now().add(const Duration(days: 1, hours: 4)),
      ),
    ],
  ),
];
