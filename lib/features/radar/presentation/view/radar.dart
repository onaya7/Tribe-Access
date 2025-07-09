// ignore_for_file: use_build_context_synchronously
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_cluster_manager_2/google_maps_cluster_manager_2.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' hide Cluster, ClusterManager;
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_animatedlist.dart';
import 'package:tribe/core/components/custom_emptystate.dart';
import 'package:tribe/core/components/custom_errorstate.dart';
import 'package:tribe/core/components/custom_interneterror.dart';
import 'package:tribe/core/components/custom_refreshindicator.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/constants/text.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/services/location/location_service.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/radar/data/models/eventcluster_model.dart';
import 'package:tribe/features/radar/presentation/bloc/radar_bloc.dart';
import 'package:tribe/features/radar/presentation/widget/eventcard.dart';
import 'package:tribe/features/radar/presentation/widget/radareventshimmer.dart';
import 'package:tribe/features/radar/presentation/widget/radericonhelper.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/logger.dart';

class Radar extends StatefulWidget {
  const Radar({super.key});

  @override
  State<Radar> createState() => _RadarState();
}

class _RadarState extends State<Radar> {
  final Completer<GoogleMapController> mapController = Completer<GoogleMapController>();
  final LocationService _locationService = sl<LocationService>();
  late Set<Marker> _markers;
  late ClusterManager<EventClusterModel> _clusterManager;
  late String _mapStyle;
  late bool _isMapLoaded;

  @override
  void initState() {
    super.initState();
    _markers = <Marker>{};
    _clusterManager = ClusterManager<EventClusterModel>([], _updateMarkers,
        markerBuilder: _buildMarker, stopClusteringZoom: 10, extraPercent: 0.2);
    _mapStyle = '';
    _isMapLoaded = false;
    _initialize();
  }

  Future<void> _initialize() async {
    await requestPermission();
    await setMapStyle();
    determineUserPosition();
    getEvents();
    setTodayCluster([]);
  }

  @override
  void dispose() {
    super.dispose();
    _locationService.cancelPositionStreamSubscription();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<RadarBloc, RadarState>(
      listener: (context, state) {
        if (state.status == RadarStatus.getEventWithCoordinatesSuccess) {
          logger.d('Event chief ${state.coordinateEventModel?.events}');
          setTodayCluster(state.coordinateEventModel?.events ?? []);
          determineUserPosition();
        }
      },
      child: CustomScaffold(
        body: Stack(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                return SizedBox(
                  width: constraints.maxWidth,
                  height: AppSizes.screenHeight(context) * 0.5,
                  child: Stack(
                    children: [
                      GoogleMap(
                        myLocationEnabled: true,
                        myLocationButtonEnabled: false,
                        initialCameraPosition: const CameraPosition(
                          target: LatLng(37.42796133580664, -122.085749655962),
                          zoom: 14.4746,
                        ),
                        style: _mapStyle,
                        zoomControlsEnabled: false,
                        markers: _markers,
                        onMapCreated: (controller) {
                          mapController.complete(controller);
                          _clusterManager.setMapId(controller.mapId);
                          setState(() {
                            _isMapLoaded = true;
                          });
                        },
                        onCameraMove: (position) => _clusterManager.onCameraMove(position),
                        onCameraIdle: () => _clusterManager.updateMap(),
                      ),
                      if (!_isMapLoaded)
                        const ColoredBox(
                          color: Colors.black,
                          child: SpinKitRipple(
                            color: AppColor.white,
                            size: 30,
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
            DraggableScrollableSheet(
              minChildSize: 0.5,
              maxChildSize: 1,
              initialChildSize: 0.5,
              snap: true,
              snapAnimationDuration: const Duration(milliseconds: 300),
              builder: (context, scrollController) {
                return Container(
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                  ),
                  child: BlocBuilder<RadarBloc, RadarState>(
                    builder: (context, state) {
                      if (state.status == RadarStatus.getEventWithCoordinatesLoading) {
                        return const RadarEventShimmer();
                      } else if (state.status == RadarStatus.getEventWithCoordinatesError) {
                        if (state.errorMessage.startsWith('Please')) {
                          return CustomInternetError(
                            title: l10n.internetError,
                            useBtn: true,
                            onPressed: () => getEvents(),
                          );
                        } else {
                          return CustomErrorState(
                            title: l10n.getEventError,
                            useBtn: true,
                            onPressed: () => getEvents(),
                          );
                        }
                      }
                      final groupedEvents = UiHelpers.groupEventsByDate(state.coordinateEventModel?.events ?? []);
                      return Column(
                        children: [
                          if (groupedEvents.isEmpty)
                            Expanded(
                              child: CustomEmptyState(
                                title: l10n.noEventArround,
                                useBtn: true,
                                onPressed: () => getEvents(),
                              ),
                            )
                          else
                            Expanded(
                              child: CustomRefreshIndicator(
                                displacement: 10,
                                onRefresh: () async {
                                  getEvents();
                                  try {
                                    await context
                                        .read<RadarBloc>()
                                        .stream
                                        .firstWhere(
                                          (state) => state.status == RadarStatus.getEventWithCoordinatesSuccess,
                                        )
                                        .timeout(const Duration(seconds: 10));
                                  } catch (e) {
                                    UiHelpers.showToast(context, 'error', l10n.internetError);
                                  }
                                },
                                child: ListView.builder(
                                  padding: const EdgeInsets.fromLTRB(16, 45, 16, 0),
                                  controller: scrollController,
                                  itemCount: groupedEvents.length,
                                  physics: const ClampingScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final date = groupedEvents.keys.elementAt(index);
                                    final eventList = groupedEvents[date] ?? [];
                                    return CustomAnimatedListItem(
                                      position: index,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            date,
                                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                          AppSizes.h(16),
                                          ListView.separated(
                                            itemCount: eventList.length,
                                            shrinkWrap: true,
                                            padding: EdgeInsets.zero,
                                            physics: const NeverScrollableScrollPhysics(),
                                            separatorBuilder: (context, index) => AppSizes.h(16),
                                            itemBuilder: (context, index) {
                                              final event = eventList[index];
                                              final showBadge = UiHelpers.shouldShowBadge(
                                                event.date?.start ?? DateTime.now(),
                                                event.date?.end ?? DateTime.now(),
                                              );
                                              return EventCard(
                                                imgUrl: (event.imageUrls != null && event.imageUrls!.isNotEmpty)
                                                    ? event.imageUrls!.first
                                                    : TextConst.imgError1,
                                                title: event.title ?? '',
                                                event: event.location?.placeName ?? '',
                                                venue: event.location?.address ?? '',
                                                hostImgUrl: event.hostImage ?? '',
                                                hostName: event.hostname ?? '',
                                                showBadge: showBadge,
                                                eventTime:
                                                    UiHelpers.formatEventTime(event.date?.start ?? DateTime.now()),
                                                onTap: () => UiHelpers.navigateToPage(
                                                  context,
                                                  RoutesName.eventDetailsRoute,
                                                  pathParameters: {'eventId': event.id ?? ''},
                                                ),
                                              );
                                            },
                                          ),
                                          AppSizes.h(16),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> setMapStyle() async {
    _mapStyle = await rootBundle.loadString(Assets.txt.mapStyle);
    setState(() {});
  }

  Future<void> requestPermission() async {
    final permission = await _locationService.requestPermission();
    logger.d('Permission: $permission');
    if (!permission) {
      await UiHelpers.showPermissionDialog(context);
    }
  }

  void determineUserPosition() {
    _locationService.determineUserPosition().then((position) {
      if (position != null) {
        final latLng = LatLng(position.latitude, position.longitude);
        final controller = mapController.future;
        controller.then(
            (value) => value.animateCamera(CameraUpdate.newCameraPosition(CameraPosition(target: latLng, zoom: 10))));
      }
    });
  }

  void listentoPositionChanges() {
    logger.d('Listening for position changes');
    _locationService.listenForPositionChanges((Position position) async {
      logger.d('Position: $position');
      final latLng = LatLng(position.latitude, position.longitude);
      final controller = await mapController.future;
      await controller.animateCamera(CameraUpdate.newCameraPosition(CameraPosition(target: latLng, zoom: 10)));
    });
  }

  void setTodayCluster(List<Event> events) {
    final todayEvents = events.where((event) {
      final eventDate = event.date?.start ?? DateTime.now();
      final today = DateTime.now();
      return eventDate.day == today.day && eventDate.month == today.month && eventDate.year == today.year;
    }).toList();

    final clusterItems = todayEvents.map((event) {
      final location = LatLng(event.location?.coordinates?.last ?? 0, event.location?.coordinates?.first ?? 0);
      logger.i('Sam Location: $location');
      return EventClusterModel(
        id: event.id ?? '',
        title: event.title ?? '',
        imgUrl: event.imageUrls?.firstOrNull ?? TextConst.imgError1,
        location: location,
      );
    }).toList();

    _clusterManager.setItems(clusterItems);
    _clusterManager.updateMap();
  }

  void _updateMarkers(Set<Marker> markers) {
    setState(() {
      _markers = markers;
    });
  }

  Future<Marker> _buildMarker(Cluster<EventClusterModel> cluster) async {
    return Marker(
      markerId: MarkerId(cluster.getId()),
      position: cluster.location,
      icon: cluster.isMultiple
          ? await RadarIconHelper.createClusterIcon(cluster.count)
          : await RadarIconHelper.createEventIcon(cluster.items.firstOrNull?.imgUrl ?? ''),
      onTap: () {
        UiHelpers.navigateToPage(context, RoutesName.eventDetailsRoute,
            pathParameters: {'eventId': cluster.items.firstOrNull?.id ?? ''});
        logger.d('Cluster size: ${cluster.count}');
      },
    );
  }

  void getEvents() {
    context
        .read<RadarBloc>()
        .add(const GetEventWithCoordinateEvent(latitude: '6.7119125', longitude: '3.4213906', radius: '10'));
  }

  void setCluster(List<Event> events) {
    logger.d('Whats happening: $events');
    final clusterItems = events.map((event) {
      logger.d('big chief: $event');
      final location = LatLng(event.location?.coordinates?.last ?? 0, event.location?.coordinates?.first ?? 0);
      logger.i('Sam Location: $location');
      return EventClusterModel(
        id: event.id ?? '',
        title: event.title ?? '',
        imgUrl: event.imageUrls?.firstOrNull ??
            'https://images.pexels.com/photos/787961/pexels-photo-787961.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
        location: location,
      );
    }).toList();

    _clusterManager.setItems(clusterItems);
    _clusterManager.updateMap();
  }
}
