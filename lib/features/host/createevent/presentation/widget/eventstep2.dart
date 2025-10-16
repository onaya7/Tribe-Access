import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/shared/loading/presentation/cubit/loading_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/deleteeventimage_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/tevent_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/uploadeventimage_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/widget/addpostercard.dart';
import 'package:tribe/features/host/createevent/presentation/widget/eventmediabox.dart';
import 'package:tribe/features/host/createevent/presentation/widget/uploadimage_shimmer.dart';

class EventStep2 extends StatefulWidget {
  const EventStep2({required this.formCompleted, super.key});
  final void Function({required bool isCompleted}) formCompleted;

  @override
  State<EventStep2> createState() => _EventStep2State();
}

class _EventStep2State extends State<EventStep2> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Text(
          'Add Media*',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        AppSizes.h(10),
        MultiBlocListener(
          listeners: [
            BlocListener<DeleteeventimageCubit, DeleteeventimageState>(
              listener: (context, state) {
                state.maybeWhen(
                  loading: () => context.read<LoadingCubit>().show(),
                  orElse: () {},
                  success: () {
                    context.read<LoadingCubit>().hide();
                    final eventId = context.read<TeventCubit>().state.maybeWhen(
                      orElse: () => '',
                      updateState: (event) => event?.id,
                    );
                    context.read<UploadeventimageCubit>().updateEventImage(eventId: eventId ?? '');
                  },
                  error: (message) {
                    context.read<LoadingCubit>().hide();
                    UiHelpers.showToast(context, 'error', message);
                  },
                );
              },
            ),
          ],
          child: BlocConsumer<UploadeventimageCubit, UploadeventimageState>(
            listener: (context, state) {
              state.maybeWhen(
                orElse: () {},
                error: (message, imgUrl) => UiHelpers.showToast(context, 'error', message),
                success: (data) {
                  widget.formCompleted(isCompleted: data.isNotEmpty);
                },
              );
            },
            builder: (context, state) {
              return state.maybeWhen(
                orElse: () => const Row(children: [Addpostercard()]),
                loading: () => SizedBox(
                  height: 400,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    itemCount: 3,
                    separatorBuilder: (context, index) => AppSizes.w(10),
                    itemBuilder: (context, index) => const UploadimageShimmer(),
                  ),
                ),
                success: (imageUrl) {
                  return Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 400,
                          child: ListView.separated(
                            separatorBuilder: (context, index) => AppSizes.w(10),
                            scrollDirection: Axis.horizontal,
                            itemCount: (imageUrl.length) + 1,
                            itemBuilder: (context, index) {
                              if (index == 0) {
                                return const Addpostercard();
                              }
                              final imageIndex = index - 1;
                              final image = (imageUrl.length) > imageIndex ? imageUrl[imageIndex] : null;
                              final eventId = context.read<TeventCubit>().state.maybeWhen(
                                orElse: () => '',
                                updateState: (event) => event?.id,
                              );
                              return (image != null && eventId != null && eventId.isNotEmpty)
                                  ? EventMediaBox(imageUrl: image, eventId: eventId)
                                  : const SizedBox.shrink();
                            },
                          ),
                        ),
                      ),
                    ],
                  );
                },
                error: (message, imageUrl) {
                  return Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 400,
                          child: ListView.separated(
                            separatorBuilder: (context, index) => AppSizes.w(10),
                            scrollDirection: Axis.horizontal,
                            itemCount: (imageUrl.length) + 1,
                            itemBuilder: (context, index) {
                              if (index == 0) {
                                return const Addpostercard();
                              }
                              final imageIndex = index - 1;
                              final image = (imageUrl.length) > imageIndex ? imageUrl[imageIndex] : null;
                              final eventId = context.read<TeventCubit>().state.maybeWhen(
                                orElse: () => '',
                                updateState: (event) => event?.id,
                              );
                              return (image != null && eventId != null && eventId.isNotEmpty)
                                  ? EventMediaBox(imageUrl: image, eventId: eventId)
                                  : const SizedBox.shrink();
                            },
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
