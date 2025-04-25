import 'package:google_maps_cluster_manager_2/google_maps_cluster_manager_2.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class EventClusterModel with ClusterItem {
  EventClusterModel({
    required this.id,
    required this.title,
    required this.imgUrl,
    required this.location,
  });

  final String id;
  final String title;
  final String imgUrl;

  @override
  final LatLng location;

  LatLng get eventLocation => location;
}
