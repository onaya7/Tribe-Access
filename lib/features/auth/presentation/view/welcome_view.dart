import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:gap/gap.dart';
import 'package:scroll_loop_auto_scroll/scroll_loop_auto_scroll.dart';
import 'package:tribe/config/navigators/routes_path.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final imageUrl = <String>[
      Assets.images.img1.path,
      Assets.images.img2.path,
      Assets.images.img3.path,
      Assets.images.img4.path,
      Assets.images.img5.path,
      Assets.images.img6.path,
      Assets.images.img7.path,
    ];
    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state.status == ProfileStatus.getUserSuccess) {
          UiHelpers.goToPage(context, RoutesPath.homeTab);
          sl<LocalDataStorage>().setIsLoggedIn(value: true);
        } else if (state.status == ProfileStatus.getUserError) {
          if (state.errorMessage.startsWith('Please')) {
            UiHelpers.showToast(context, 'error', l10n.internetError);
          } else {
            UiHelpers.showToast(context, 'error', l10n.errorOccurred);
          }
        }
      },
      builder: (context, state) {
        return CustomScaffold(
            appBar: CustomAppBar(
              onPressed: () => Navigator.of(context).pop(),
              backgroundColor: AppColor.black,
              elevation: 0,
            ),
            backgroundColor: AppColor.black,
            floatingActionButton: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: SizedBox(
                width: double.infinity,
                child: CustomButton(
                  text: l10n.next,
                  textColor: AppColor.gray12,
                  backgroundColor: AppColor.gray5,
                  onPressed: () {
                    context.read<ProfileBloc>().add(const ProfileEvent.getUser());
                  },
                  isLoading: state.status == ProfileStatus.getUserLoading,
                ),
              ),
            ),
            body: Stack(
              children: [
                SingleChildScrollView(
                  physics: const NeverScrollableScrollPhysics(),
                  child: Column(
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
                        color: AppColor.black,
                        child: Column(
                          children: <Widget>[
                            ShaderMask(
                              shaderCallback: (bounds) => const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFFFFFFF2), Color(0xff999999)],
                              ).createShader(bounds),
                              child: BlocBuilder<AuthBloc, AuthState>(
                                builder: (context, state) {
                                  return Text(
                                    l10n.welcomeTitle(state.name),
                                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: AppColor.gray1,
                                        ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(
                            delay: 200.ms,
                            duration: 1000.ms,
                          ),
                      const Gap(60),
                      Stack(
                        children: [
                          SizedBox(
                            // color: AppColor.red11,
                            height: MediaQuery.of(context).size.height,
                            child: ScrollLoopAutoScroll(
                              reverseScroll: true,
                              enableScrollInput: false,
                              scrollDirection: Axis.vertical,
                              gap: 2,
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: SizedBox(
                                  width: MediaQuery.of(context).size.width,
                                  child: MasonryGridView(
                                    physics: const NeverScrollableScrollPhysics(),
                                    gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 3,
                                    ),
                                    mainAxisSpacing: 10,
                                    crossAxisSpacing: 4,
                                    shrinkWrap: true,
                                    children: [
                                      Container(
                                        height: 100,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          image: DecorationImage(
                                            image: AssetImage(imageUrl[2]),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      )
                                          .animate(
                                              // onPlay: (controller) =>
                                              //     controller.repeat(),
                                              )
                                          .flipV(
                                            delay: 200.ms,
                                            duration: 1000.ms,
                                          )
                                          .then()
                                          .shimmer(),
                                      Container(
                                        height: 150,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          image: DecorationImage(
                                            image: AssetImage(imageUrl[6]),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      )
                                          .animate(
                                              // onPlay: (controller) =>
                                              //     controller.repeat(),
                                              )
                                          .flipH(
                                            delay: 200.ms,
                                            duration: 1000.ms,
                                          )
                                          .then()
                                          .shimmer(),
                                      Container(
                                        height: 200,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          image: DecorationImage(
                                            image: AssetImage(imageUrl[3]),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      )
                                          .animate(
                                              // onPlay: (controller) =>
                                              //     controller.repeat(),
                                              )
                                          .flipV(
                                            delay: 200.ms,
                                            duration: 1000.ms,
                                          )
                                          .then()
                                          .shimmer(),
                                      Container(
                                        height: 150,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          image: DecorationImage(
                                            image: AssetImage(imageUrl[0]),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      )
                                          .animate(
                                              // onPlay: (controller) =>
                                              //     controller.repeat(),
                                              )
                                          .flipH(
                                            delay: 200.ms,
                                            duration: 1000.ms,
                                          )
                                          .then()
                                          .shimmer(),
                                      Container(
                                        height: 200,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          image: DecorationImage(
                                            image: AssetImage(imageUrl[2]),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      )
                                          .animate(
                                              // onPlay: (controller) =>
                                              //     controller.repeat(),
                                              )
                                          .flipV(
                                            delay: 200.ms,
                                            duration: 1000.ms,
                                          )
                                          .then()
                                          .shimmer(),
                                      Container(
                                        height: 200,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          image: DecorationImage(
                                            image: AssetImage(imageUrl[4]),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      )
                                          .animate(
                                              // onPlay: (controller) =>
                                              //     controller.repeat(),
                                              )
                                          .flipH(
                                            delay: 200.ms,
                                            duration: 1000.ms,
                                          )
                                          .then()
                                          .shimmer(),
                                      Container(
                                        height: 150,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          image: DecorationImage(
                                            image: AssetImage(imageUrl[2]),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      )
                                          .animate(
                                              // onPlay: (controller) =>
                                              //     controller.repeat(),
                                              )
                                          .flipV(
                                            delay: 200.ms,
                                            duration: 1000.ms,
                                          )
                                          .then()
                                          .shimmer(),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Gradient top
                          Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            child: Assets.images.gradientTop.image(
                              width: 393,
                              height: 492,
                              fit: BoxFit.cover,
                            ),
                          ),
                          // Gradient bottom
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Assets.images.gradientBottom.image(
                              width: 393,
                              height: 492,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Assets.images.gradientBottom.image(
                    width: 393,
                    height: 492,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ));
      },
    );
  }
}
