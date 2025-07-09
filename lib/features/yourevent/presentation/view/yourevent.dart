import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_pagetransformer.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/yourevent/presentation/bloc/yourevent_bloc.dart';
import 'package:tribe/features/yourevent/presentation/widget/all.dart';
import 'package:tribe/features/yourevent/presentation/widget/applewalletwidget.dart';
import 'package:tribe/features/yourevent/presentation/widget/attending.dart';
import 'package:tribe/features/yourevent/presentation/widget/past.dart';
import 'package:tribe/features/yourevent/presentation/widget/saved.dart';
import 'package:tribe/features/yourevent/presentation/widget/youreventappbar.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';

class YourEvents extends StatefulWidget {
  const YourEvents({super.key});

  @override
  State<YourEvents> createState() => _YourEventsState();
}

class _YourEventsState extends State<YourEvents> {
  late int _selectedIndex;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
    _pageController = PageController(initialPage: _selectedIndex);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<YoureventBloc>().add(const GetUserEvent(status: 'all'));
      context.read<YoureventBloc>().add(const GetUserTickets());
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return CustomScaffold(
      appBar: CustomAppBar(
        useLeading: false,
        bottom: YourEventAppBar(
          selectedIndex: _selectedIndex,
          onChange: ({required index}) {
            _onTabChanged(index);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 250,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: Assets.images.backgroundGlow.image().image,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                BlocBuilder<YoureventBloc, YourEventState>(
                  buildWhen: (previous, current) =>
                      current.status == YourEventStatus.getUserTicketsLoading ||
                      current.status == YourEventStatus.getUserTicketsError ||
                      current.status == YourEventStatus.getUserTicketsSuccess,
                  builder: (context, state) {
                    return Positioned.fill(
                      left: 10,
                      right: 10,
                      top: 95,
                      child: Column(
                        children: [
                          if (state.status == YourEventStatus.getUserTicketsLoading)
                            const SpinKitRipple(
                              color: AppColor.white,
                              size: 30,
                            )
                          else
                            state.status == YourEventStatus.getUserTicketsError
                                ? const Center(child: Text('Error loading tickets'))
                                : (state.paidTickets?.isEmpty ?? true)
                                    ? const Center(child: Text('No tickets available'))
                                    : AppleWalletWidget(
                                        cards: state.paidTickets ?? const [],
                                      )
                        ],
                      ),
                    );
                  },
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: () => context.pushNamed(RoutesName.allTicketsRoute, extra: {
                      'data': context.read<YoureventBloc>().state.paidTickets,
                    }),
                    child: Container(
                      height: 60,
                      decoration: BoxDecoration(
                        color: AppColor.gray12,
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        l10n.seeAllTickets,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColor.white,
                              fontWeight: FontWeight.w600,
                            ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                )
              ],
            ),
            AppSizes.h(16),
            Expanded(
              child: CustomPageTransformer(
                pageController: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                children: const [All(), Attending(), Saved(), Past()],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onTabChanged(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    switch (index) {
      case 0:
        context.read<YoureventBloc>().add(const GetUserEvent(status: 'all'));
        context.read<YoureventBloc>().add(const GetUserTickets());
      case 1:
        context.read<YoureventBloc>().add(const GetUserEvent(status: 'attending'));
      case 2:
        context.read<YoureventBloc>().add(const GetUserEvent(status: 'saved'));
      case 3:
        context.read<YoureventBloc>().add(const GetUserEvent(status: 'past'));
      default:
        break;
    }
  }
}

class TicketModel {
  TicketModel({required this.eventName, required this.eventDate, required this.ticketType, required this.address});
  final String eventName;
  final String eventDate;
  final String ticketType;
  final String address;
}
