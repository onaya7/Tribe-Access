// ignore_for_file: use_build_context_synchronously
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_cluster_manager_2/google_maps_cluster_manager_2.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart'
    hide Cluster, ClusterManager;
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
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/core/shared/location/domain/entities/user_location.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
import 'package:tribe/features/user/radar/data/models/eventcluster_model.dart';
import 'package:tribe/features/user/radar/presentation/bloc/radarbloc/radar_bloc.dart';
import 'package:tribe/features/user/radar/presentation/widget/eventcard.dart';
import 'package:tribe/features/user/radar/presentation/widget/radar_search_bar.dart';
import 'package:tribe/features/user/radar/presentation/widget/radareventshimmer.dart';
import 'package:tribe/features/user/radar/presentation/widget/radericonhelper.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/logger.dart';

class Radar extends StatefulWidget {
  const Radar({super.key});

  @override
  State<Radar> createState() => _RadarState();
}

class _RadarState extends State<Radar> {
  final Completer<GoogleMapController> mapController =
      Completer<GoogleMapController>();
  final LocationService _locationService = sl<LocationService>();
  late Set<Marker> _markers;
  late ClusterManager<EventClusterModel> _clusterManager;
  late String _mapStyle;
  late bool _isMapLoaded;
  late Map<String, dynamic> filter;
  late double zoom;
  bool _hasInitializedEvents = false;

  @override
  void initState() {
    super.initState();
    _markers = <Marker>{};
    _clusterManager = ClusterManager<EventClusterModel>(
      [],
      _updateMarkers,
      markerBuilder: _buildMarker,
      stopClusteringZoom: 10,
      extraPercent: 0.2,
    );
    _mapStyle = '';
    _isMapLoaded = false;
    zoom = 16;
    _initialize();
  }

  Future<void> _initialize() async {
    await requestPermission();
    await setMapStyle();
    setTodayCluster([]);
    // Move the current location event dispatch to didChangeDependencies
    // to ensure the bloc context is available
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Dispatch the current location event after the widget is built
    // and bloc context is available, but only once
    if (!_hasInitializedEvents) {
      _hasInitializedEvents = true;
      logger.d('🚀 Initializing events on first load');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        getEventsWithCurrentLocation();
      });
    }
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
        logger.d('📋 BlocListener received state: ${state.status}');
        if (state.status == RadarStatus.getEventWithCoordinatesSuccess ||
            state.status == RadarStatus.getEventsByFilterSuccess ||
            state.status == RadarStatus.getEventsWithCurrentLocationSuccess) {
          logger.d(
            '✅ Successfully received events: ${state.coordinateEventModel?.events?.length ?? 0} events',
          );
          logger.d('Event chief ${state.coordinateEventModel?.events}');
          setTodayCluster(state.coordinateEventModel?.events ?? []);
          _moveToFirstEvent(state.coordinateEventModel?.events ?? []);

          // determineUserPosition();
        } else if (state.status ==
            RadarStatus.getEventsWithCurrentLocationError) {
          logger.e('❌ Current location error: ${state.errorMessage}');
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
                    alignment: Alignment.topCenter,
                    children: [
                      GoogleMap(
                        myLocationEnabled: true,
                        myLocationButtonEnabled: false,
                        initialCameraPosition: CameraPosition(
                          target: const LatLng(
                            43.6532,
                            -79.3832,
                          ), // Toronto as default
                          zoom: zoom,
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
                        onCameraMove: (position) =>
                            _clusterManager.onCameraMove(position),
                        onCameraIdle: () => _clusterManager.updateMap(),
                      ),
                      if (!_isMapLoaded)
                        const ColoredBox(
                          color: Colors.black,
                          child: SpinKitRipple(color: AppColor.white, size: 30),
                        ),
                    ],
                  ),
                );
              },
            ),
            DraggableScrollableSheet(
              minChildSize: 0.5,
              snap: true,
              snapAnimationDuration: const Duration(milliseconds: 300),
              builder: (context, scrollController) {
                return Container(
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: BlocBuilder<RadarBloc, RadarState>(
                    builder: (context, state) {
                      logger.d(state);
                      if (state.status ==
                              RadarStatus.getEventWithCoordinatesLoading ||
                          state.status ==
                              RadarStatus.getEventsByFilterLoading ||
                          state.status ==
                              RadarStatus.getEventsWithCurrentLocationLoading) {
                        return const RadarEventShimmer();
                      } else if (state.status ==
                              RadarStatus.getEventWithCoordinatesError ||
                          state.status == RadarStatus.getEventsByFilterError ||
                          state.status ==
                              RadarStatus.getEventsWithCurrentLocationError) {
                        if (state.errorMessage.startsWith('Please')) {
                          return CustomInternetError(
                            title: l10n.internetError,
                            useBtn: true,
                            onPressed: () {
                              logger.d('🔄 Internet error retry pressed');
                              getEventsWithCurrentLocation();
                            },
                          );
                        } else {
                          return CustomErrorState(
                            title: l10n.getEventError,
                            useBtn: true,
                            onPressed: () {
                              logger.d('🔄 Error state retry pressed');
                              getEventsWithCurrentLocation();
                            },
                          );
                        }
                      }
                      final groupedEvents = UiHelpers.groupEventsByDate(
                        state.coordinateEventModel?.events ?? [],
                      );
                      return Column(
                        children: [
                          if (groupedEvents.isEmpty)
                            Expanded(
                              child: CustomEmptyState(
                                title: l10n.noEventArround,
                                useBtn: true,
                                onPressed: () {
                                  logger.d('🔄 Empty state retry pressed');
                                  getEventsWithCurrentLocation();
                                },
                              ),
                            )
                          else
                            Expanded(
                              child: CustomRefreshIndicator(
                                onRefresh: () async {
                                  logger.d(
                                    '🔄 Refresh button pressed - getting events with current location',
                                  );
                                  getEventsWithCurrentLocation();
                                  try {
                                    await context
                                        .read<RadarBloc>()
                                        .stream
                                        .firstWhere(
                                          (state) =>
                                              state.status ==
                                              RadarStatus
                                                  .getEventsWithCurrentLocationSuccess,
                                        )
                                        .timeout(const Duration(seconds: 10));
                                    logger.d(
                                      '✅ Refresh completed successfully',
                                    );
                                  } catch (e) {
                                    logger.e('❌ Refresh failed: $e');
                                    UiHelpers.showToast(
                                      context,
                                      'error',
                                      l10n.internetError,
                                    );
                                  }
                                },
                                child: ListView.builder(
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    45,
                                    16,
                                    0,
                                  ),
                                  controller: scrollController,
                                  itemCount: groupedEvents.length,
                                  physics: const ClampingScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final date = groupedEvents.keys.elementAt(
                                      index,
                                    );
                                    final eventList = groupedEvents[date] ?? [];
                                    return CustomAnimatedListItem(
                                      position: index,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            date,
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineSmall
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                          AppSizes.h(16),
                                          ListView.separated(
                                            itemCount: eventList.length,
                                            shrinkWrap: true,
                                            padding: EdgeInsets.zero,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            separatorBuilder:
                                                (context, index) =>
                                                    AppSizes.h(16),
                                            itemBuilder: (context, index) {
                                              final event = eventList[index];
                                              final showBadge =
                                                  UiHelpers.shouldShowBadge(
                                                    event.date?.start ??
                                                        DateTime.now(),
                                                    event.date?.end ??
                                                        DateTime.now(),
                                                  );
                                              return EventCard(
                                                imgUrl:
                                                    (event.imageUrls != null &&
                                                        event
                                                            .imageUrls!
                                                            .isNotEmpty)
                                                    ? event.imageUrls!.first
                                                    : TextConst.imgError1,
                                                title: event.title ?? '',
                                                event:
                                                    event.location?.placeName ??
                                                    '',
                                                venue:
                                                    event.location?.address ??
                                                    '',
                                                hostImgUrl:
                                                    event.hostImage ?? '',
                                                hostName: event.hostname ?? '',
                                                showBadge: showBadge,
                                                eventTime:
                                                    UiHelpers.formatEventTime(
                                                      event.date?.start ??
                                                          DateTime.now(),
                                                    ),
                                                onTap: () =>
                                                    UiHelpers.navigateToPage(
                                                      context,
                                                      RoutesName
                                                          .eventDetailsRoute,
                                                      pathParameters: {
                                                        'eventId':
                                                            event.id ?? '',
                                                      },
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
            Positioned(
              top: 40,
              left: 16,
              right: 16,
              child: RadarSearchBar(
                onFilterCallBack: getEventsByFilter,
                onLocationCallBack: getEventsFromSearchCoordinate,
              ),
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
          (value) => value.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(target: latLng, zoom: zoom),
            ),
          ),
        );
      }
    });
  }

  void listentoPositionChanges() {
    logger.d('Listening for position changes');
    _locationService.listenForPositionChanges((Position position) async {
      logger.e('Position: $position');
      final latLng = LatLng(position.latitude, position.longitude);
      final controller = await mapController.future;
      await controller.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(target: latLng, zoom: zoom),
        ),
      );
    });
  }

  void setTodayCluster(List<Event> events) {
    _markers.clear();
    final clusterItems = events.map((event) {
      // Fix coordinate order: coordinates are [latitude, longitude]
      final coordinates = event.location?.coordinates;
      final location = LatLng(
        coordinates != null && coordinates.length >= 2
            ? coordinates[0] // latitude (first element)
            : 0.0,
        coordinates != null && coordinates.length >= 2
            ? coordinates[1] // longitude (second element)
            : 0.0,
      );

      logger.d(
        'Event: ${event.title}, Location: $location, Raw coordinates: $coordinates',
      );

      return EventClusterModel(
        id: event.id ?? '',
        title: event.title ?? '',
        imgUrl: event.imageUrls?.firstOrNull ?? TextConst.imgError1,
        location: location,
      );
    }).toList();

    _clusterManager
      ..setItems(clusterItems)
      ..updateMap();
  }

  void _updateMarkers(Set<Marker> markers) {
    setState(() {
      _markers = markers;
    });
  }

  Future<Marker> _buildMarker(Cluster<EventClusterModel> cluster) async {
    logger.i('Building marker for cluster: ${cluster.count}');
    BitmapDescriptor icon;
    final id = cluster.getId();
    final pos = cluster.location;

    try {
      // icon = await RadarIconHelper.createFramedMarkerWithPngOverlay(
      //   backgroundImageUrl: cluster.items.first.imgUrl,
      //   size: const Size(100, 100),
      //   clusterCount: cluster.isMultiple ? cluster.count : null,
      // );
      if (cluster.isMultiple) {
        // Just use first item's image as background in the cluster marker
        // final firstImage = cluster.items.first.imgUrl;

        icon = await RadarIconHelper.createClusterIcon(cluster.count);
      } else {
        final imgUrl = cluster.items.first.imgUrl;

        // icon = await RadarIconHelper.createMaskedMarker(
        //   maskAssetPath: Assets.images.tickyLeft.path,
        //   imageUrl: imgUrl,
        //   size: const Size(80, 80),
        // );
        icon = await RadarIconHelper.createEventIcon(imgUrl);
      }
    } catch (e, st) {
      logger.e('Marker icon error for $id: $e\n$st');
      icon = BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure);
    }

    return Marker(
      markerId: MarkerId(id),
      position: pos,
      icon: icon,
      onTap: () {
        UiHelpers.navigateToPage(
          context,
          RoutesName.eventDetailsRoute,
          pathParameters: {'eventId': cluster.items.firstOrNull?.id ?? ''},
        );
        logger.d('Cluster size: ${cluster.count}');
      },
    );
  }

  void getEventsWithCurrentLocation() {
    logger.d('📍 Dispatching GetEventsWithCurrentLocationEvent');
    // Now using bloc to handle current location internally
    context.read<RadarBloc>().add(
      const RadarEvent.getEventsWithCurrentLocation(),
    );
  }

  void getEventsFromSearchCoordinate(UserLocation rd) {
    context.read<RadarBloc>().add(
      GetEventWithCoordinateEvent(
        latitude: rd.latitude.toString(),
        longitude: rd.longitude.toString(),
        radius: '100',
      ),
    );
  }

  void getEventsByFilter(Map<String, dynamic> filtervalues) {
    context.read<RadarBloc>().add(
      GetEventsByFilterEvent(
        startDate: filtervalues['startDate'] as String,
        endDate: filtervalues['endDate'] as String,
        location: filtervalues['location'] as FilterLocation,
        priceRangeMax: filtervalues['priceRangeMax'] as double,
        priceRangeMin: filtervalues['priceRangeMin'] as double,
        searchRadiusKm: filtervalues['searchRadiusKm'] as double,
      ),
    );
  }

  void setCluster(List<Event> events) {
    logger.d('Setting cluster for ${events.length} events');
    final clusterItems = events.map((event) {
      // Fix coordinate order: coordinates are [latitude, longitude]
      final coordinates = event.location?.coordinates;
      final location = LatLng(
        coordinates != null && coordinates.length >= 2
            ? coordinates[0] // latitude (first element)
            : 0.0,
        coordinates != null && coordinates.length >= 2
            ? coordinates[1] // longitude (second element)
            : 0.0,
      );

      logger.d(
        'Event: ${event.title}, Location: $location, Raw coordinates: $coordinates',
      );

      return EventClusterModel(
        id: event.id ?? '',
        title: event.title ?? '',
        imgUrl: event.imageUrls?.firstOrNull ?? TextConst.imgError1,
        location: location,
      );
    }).toList();

    _clusterManager
      ..setItems(clusterItems)
      ..updateMap();
  }

  Future<void> _moveToFirstEvent(List<Event> events) async {
    if (events.isEmpty) return;
    final e = events.first;

    // Fix coordinate order: coordinates are [latitude, longitude]
    final coordinates = e.location?.coordinates;
    final lat = coordinates != null && coordinates.length >= 2
        ? coordinates[0] // latitude (first element)
        : 0.0;
    final lng = coordinates != null && coordinates.length >= 2
        ? coordinates[1] // longitude (second element)
        : 0.0;

    logger.d('Moving to first event: ${e.title}, Lat: $lat, Lng: $lng');

    final controller = await mapController.future;
    await controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: LatLng(lat, lng), zoom: zoom),
      ),
    );
  }
}
