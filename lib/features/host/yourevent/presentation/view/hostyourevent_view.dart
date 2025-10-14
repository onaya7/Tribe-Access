import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_refreshindicator.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customstate_widgets.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/host/home/presentation/widget/nexteventcard.dart';
import 'package:tribe/features/host/yourevent/presentation/cubit/getyourevent_cubit.dart';
import 'package:tribe/features/user/home/presentation/widget/homeeventshimmer.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/utils/logger.dart';

class HostYourEventView extends StatefulWidget {
  const HostYourEventView({super.key});

  @override
  State<HostYourEventView> createState() => _HostYourEventViewState();
}

class _HostYourEventViewState extends State<HostYourEventView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _getYoureventsStats();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(
        backgroundColor: Colors.transparent,
        useLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Your Events',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 30),
            ),
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        decoration: BoxDecoration(
          image: DecorationImage(image: Assets.images.backgroundGlow.image().image, fit: BoxFit.cover),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: CustomRefreshIndicator(
                  onRefresh: _getYoureventsStats,
                  child: BlocBuilder<GetyoureventCubit, GetyoureventState>(
                    buildWhen: (previous, current) => current.maybeWhen(
                      orElse: () => false,
                      loading: () => true,
                      error: (message) => true,
                      success: (data) => true,
                    ),
                    builder: (context, state) {
                      return state.maybeWhen(
                        loading: HomeEventShimmer.new,
                        error: (message) => ErrorStateWidget(message: message, onRetry: _getYoureventsStats),
                        orElse: LoadingIndicator.new,
                        success: (data) {
                          if (data.events == null || data.events!.isEmpty) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.category, size: 50, color: AppColor.white),
                                  AppSizes.h(8),
                                  const Text('No events found'),
                                ],
                              ),
                            );
                          }
                          return ListView.separated(
                            controller: _scrollController,
                            physics: const AlwaysScrollableScrollPhysics(),
                            itemCount: (data.events?.length ?? 0) + 1,
                            separatorBuilder: (context, index) => AppSizes.h(12),
                            itemBuilder: (context, index) {
                              if (index == (data.events?.length ?? 0)) {
                                return BlocBuilder<GetyoureventCubit, GetyoureventState>(
                                  builder: (context, state) {
                                    return state.maybeWhen(
                                      loadingMore: () => const Padding(
                                        padding: EdgeInsets.all(2),
                                        child: SpinKitThreeBounce(color: AppColor.white, size: 20),
                                      ),
                                      orElse: () => const SizedBox.shrink(),
                                    );
                                  },
                                );
                              }

                              final event = data.events?[index];
                              final id = event?.id ?? 'N/A';
                              final name = event?.title ?? 'N/A';
                              final location = event?.location?.address ?? 'N/A';
                              // const revenue = 0;
                              final ticketsSold = event?.totalTicketsSold ?? 0;
                              // const pageVisits = 0;
                              final imgurl = (event?.imageUrls?.firstOrNull as String?) ?? 'N/A';
                              return NextEventCard(
                                id: id,
                                name: name,
                                location: location,
                                ticketsSold: ticketsSold,
                                imgUrl: imgurl,
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _getYoureventsStats() async {
    await context.read<GetyoureventCubit>().fetchYourEvents();
  }

  void _onScroll() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
      logger.i('Reached the bottom of the list');
      context.read<GetyoureventCubit>().fetchMoreEvents();
    }
  }
}
