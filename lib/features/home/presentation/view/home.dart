import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_pagetransformer.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customblurbg.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/home/presentation/bloc/home_bloc.dart';
import 'package:tribe/features/home/presentation/widget/concerts.dart';
import 'package:tribe/features/home/presentation/widget/djs.dart';
import 'package:tribe/features/home/presentation/widget/explore.dart';
import 'package:tribe/features/home/presentation/widget/happennow.dart';
import 'package:tribe/features/home/presentation/widget/homeappbarfilter.dart';
import 'package:tribe/features/home/presentation/widget/notificationicon.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late int _selectedIndex;
  late PageController _pageController;
  late ScrollController _scrollController;
  bool _showFab = true;

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
    _pageController = PageController();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CustomScaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: Assets.images.backgroundGlow.image().image,
                fit: BoxFit.cover,
              ),
            ),
          ),
          NestedScrollView(
            floatHeaderSlivers: true,
            controller: _scrollController,
            headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
              return <Widget>[
                SliverAppBar(
                  floating: true,
                  snap: true,
                  pinned: false,
                  backgroundColor: Colors.transparent,
                  flexibleSpace: FlexibleSpaceBar(
                    background: CustomBlurBg(
                      child: Container(
                        color: Colors.transparent,
                      ),
                    ),
                  ),
                  bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(0),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10, right: 0, bottom: 10),
                      child: Row(
                        children: [
                          const NotificationIcon(hasNotification: true),
                          AppSizes.w(8),
                          HomeAppBarFilter(
                            selectedIndex: _selectedIndex,
                            onChange: _onItemTapped,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ];
            },
            body: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: CustomPageTransformer(
                pageController: _pageController,
                onPageChanged: _onPageChanged,
                children: const <Widget>[
                  Explore(),
                  HappenNow(),
                  Djs(),
                  Concerts(),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          );
        },
        child: _showFab
            ? Container(
                key: ValueKey<bool>(_showFab),
                color: Colors.transparent,
                padding: const EdgeInsets.all(20),
                child: Container(
                  width: AppSizes.screenWidth(context),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(color: AppColor.gray10.withOpacity(0.5), width: 1),
                  ),
                  child: Row(
                    children: [
                      Assets.icons.search.svg(),
                      AppSizes.w(8),
                      Text(
                        l10n.search,
                        style: TextStyle(
                          color: AppColor.gray1,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : SizedBox.shrink(
                key: ValueKey<bool>(_showFab),
              ),
      ),
    );
  }

  void _scrollListener() {
    if (_scrollController.position.userScrollDirection == ScrollDirection.reverse) {
      if (_showFab) {
        setState(() {
          _showFab = false;
        });
      }
    } else if (_scrollController.position.userScrollDirection == ScrollDirection.forward) {
      if (!_showFab) {
        setState(() {
          _showFab = true;
        });
      }
    }
  }

  void _onPageChanged(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onItemTapped(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    switch (index) {
      case 0:
        context.read<HomeBloc>().add(const GetEventWithLimitEvent(page: '1', limit: '10'));
      case 1:
        context.read<HomeBloc>().add(
              GetEventWithDatesEvent(
                startDate: DateTime.now(),
                endDate: DateTime.now().add(const Duration(days: 1)),
              ),
            );
      case 2:
        context.read<HomeBloc>().add(
              const GetEventWithTagEvent(
                tag: 'DJs',
              ),
            );
      case 3:
        context.read<HomeBloc>().add(
              const GetEventWithTagEvent(
                tag: 'Concerts',
              ),
            );
      default:
        break;
    }
  }
}
