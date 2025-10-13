import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_refreshindicator.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customstate_widgets.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/host/home/presentation/widget/nexteventcard.dart';
import 'package:tribe/features/host/yourevent/presentation/cubit/getyourevent_cubit.dart';
import 'package:tribe/gen/assets.gen.dart';

class HostYourEventView extends StatefulWidget {
  const HostYourEventView({super.key});

  @override
  State<HostYourEventView> createState() => _HostYourEventViewState();
}

class _HostYourEventViewState extends State<HostYourEventView> {
  @override
  void initState() {
    super.initState();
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
          child: BlocBuilder<GetyoureventCubit, GetyoureventState>(
            builder: (context, state) {
              return state.maybeWhen(
                loading: LoadingIndicator.new,
                error: (message) => ErrorStateWidget(message: message, onRetry: _getYoureventsStats),
                orElse: LoadingIndicator.new,
                success: (data) {
                  return CustomRefreshIndicator(
                    onRefresh: _getYoureventsStats,
                    child: ListView.separated(
                      itemCount: data.events?.length ?? 0,
                      separatorBuilder: (context, index) => AppSizes.h(12),
                      itemBuilder: (context, index) {
                        final event = data.events?[index];
                        final name = event?.title ?? 'N/A';
                        final location = event?.location?.address ?? 'N/A';
                        // const revenue = 0;
                        final ticketsSold = event?.totalTicketsSold ?? 0;
                        // const pageVisits = 0;
                        final imgurl = (event?.imageUrls?.firstOrNull as String?) ?? 'N/A';
                        return NextEventCard(name: name, location: location, ticketsSold: ticketsSold, imgUrl: imgurl);
                      },
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _getYoureventsStats() async {
    await context.read<GetyoureventCubit>().fetchYourEvents(page: 1, limit: 10, status: 'published');
  }
}
