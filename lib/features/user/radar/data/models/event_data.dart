import 'package:tribe/features/user/radar/data/models/event_model.dart';

const String randomImage =
    'https://images.pexels.com/photos/1563356/pexels-photo-1563356.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2';
final events = [
  EventModel(
    date: DateTime.now(),
    events: [
      Events(
        imgUrl: randomImage,
        title: 'Event Happening Now',
        event: 'Webinar',
        venue: 'Online',
        hostImgUrl: randomImage,
        hostName: 'Google',
        eventTime: DateTime.now(),
        latitude: 6.7122,
        longitude: 3.4223,
      ),
      Events(
        imgUrl: randomImage,
        title: 'Event in 90 Minutes',
        event: 'Webinar',
        venue: 'Online',
        hostImgUrl: randomImage,
        hostName: 'Google',
        eventTime: DateTime.now().add(const Duration(minutes: 91)),
        latitude: 6.7222,
        longitude: 3.4323,
      ),
      Events(
        imgUrl: randomImage,
        title: 'Event in More Than 90 Minutes',
        event: 'Webinar',
        venue: 'Online',
        hostImgUrl: randomImage,
        hostName: 'Google',
        eventTime: DateTime.now().add(const Duration(minutes: 120)),
        latitude: 6.7322,
        longitude: 3.4423,
      ),
    ],
  ),
  EventModel(
    date: DateTime.now().subtract(const Duration(days: 1)),
    events: [
      Events(
        imgUrl: randomImage,
        title: 'Past Event 1',
        event: 'Webinar',
        venue: 'Online',
        hostImgUrl: randomImage,
        hostName: 'Google',
        eventTime: DateTime.now().add(const Duration(days: 1)),
        latitude: 6.7422,
        longitude: 3.4523,
      ),
      Events(
        imgUrl: randomImage,
        title: 'Past Event 2',
        event: 'Webinar',
        venue: 'Online',
        hostImgUrl: randomImage,
        hostName: 'Google',
        eventTime: DateTime.now().add(const Duration(days: 1, hours: 2)),
        latitude: 6.5676,
        longitude: 3.3672,
      ),
      Events(
        imgUrl: randomImage,
        title: 'Past Event 3',
        event: 'Webinar',
        venue: 'Online',
        hostImgUrl: randomImage,
        hostName: 'Google',
        eventTime: DateTime.now().add(const Duration(days: 1, hours: 4)),
        latitude: 6.5617,
        longitude: 3.3734,
      ),
    ],
  ),
];
