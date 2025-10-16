import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/features/host/createevent/data/models/event_request_model.dart';
import 'package:tribe/features/host/createevent/data/models/eventstate_model.dart';

part 'tevent_cubit.freezed.dart';
part 'tevent_state.dart';

@lazySingleton
class TeventCubit extends Cubit<TeventState> {
  TeventCubit() : super(const TeventState.initial());

  final EventstateModel _eventstateModel = const EventstateModel();

  Future<void> updateStep1({required bool eventStep1Completed}) async {
    final updated = _eventstateModel.copyWith(eventStep1Completed: eventStep1Completed);
    emit(TeventState.updateState(data: updated));
  }

  Future<void> updateStep2({required bool eventStep2Completed}) async {
    final updated = _eventstateModel.copyWith(eventStep2Completed: eventStep2Completed);
    emit(TeventState.updateState(data: updated));
  }

  Future<void> updateStep3({required bool eventStep3Completed}) async {
    final updated = _eventstateModel.copyWith(eventStep3Completed: eventStep3Completed);
    emit(TeventState.updateState(data: updated));
  }

  void updateEventData({
    String? eventName,
    String? startDate,
    String? endDate,
    String? startTime,
    String? endTime,
    Location? location,
    String? description,
    String? categories,
    List<String>? tags,
    bool? isPaidEvent,
    bool? isExternalEvent,
    String? externalLink,
    SocialLinks? socialLinks,
    List<dynamic>? paymentProviders,
    String? ticketsVariation,
    String? visibility,
    int? capacity,
    int? repeats,
    String? eventType,
    String? currency,
  }) {
    final updated = _eventstateModel.copyWith(
      eventName: eventName,
      startDate: startDate,
      endDate: endDate,
      startTime: startTime,
      endTime: endTime,
      location: location,
      description: description,
      categories: categories,
      tags: tags,
      isPaidEvent: isPaidEvent,
      externalLink: externalLink,
      isExternalEvent: isExternalEvent,
      socialLinks: socialLinks,
      paymentProviders: paymentProviders,
      ticketsVariation: ticketsVariation,
      visibility: visibility,
      capacity: capacity,
      repeats: repeats,
      eventType: eventType,
      currency: currency,
    );
    emit(TeventState.updateState(data: updated));
  }

  void updateEventId(String eventId) {
    final currentData = state.maybeWhen(orElse: () => null, updateState: (data) => data);
    if (currentData == null) return;
    final updated = currentData.copyWith(id: eventId);

    emit(TeventState.updateState(data: updated));
  }
}
