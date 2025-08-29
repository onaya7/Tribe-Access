import 'package:freezed_annotation/freezed_annotation.dart';

part 'scanticket_model.freezed.dart';
part 'scanticket_model.g.dart';

@freezed
class ScanTicketModel with _$ScanTicketModel {
  const factory ScanTicketModel({@JsonKey(name: 'userTicket') UserTicket? userTicket}) = _ScanTicketModel;

  factory ScanTicketModel.fromJson(Map<String, dynamic> json) => _$ScanTicketModelFromJson(json);
}

@freezed
class UserTicket with _$UserTicket {
  const factory UserTicket({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'userId') UserId? userId,
    @JsonKey(name: 'ticketId') dynamic ticketId,
    @JsonKey(name: 'rsvp') bool? rsvp,
    @JsonKey(name: 'eventId') EventId? eventId,
    @JsonKey(name: 'paymentId') dynamic paymentId,
    @JsonKey(name: 'claimed') bool? claimed,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'code') String? code,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
  }) = _UserTicket;

  factory UserTicket.fromJson(Map<String, dynamic> json) => _$UserTicketFromJson(json);
}

@freezed
class EventId with _$EventId {
  const factory EventId({
    @JsonKey(name: 'date') Date? date,
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'isExternalEvent') bool? isExternalEvent,
    @JsonKey(name: 'externalEventLink') String? externalEventLink,
    @JsonKey(name: 'hostname') String? hostname,
    @JsonKey(name: 'hostNumber') String? hostNumber,
    @JsonKey(name: 'hostEmailAddress') String? hostEmailAddress,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'location') EventIdLocation? location,
    @JsonKey(name: 'tags') List<String>? tags,
    @JsonKey(name: 'category') String? category,
    @JsonKey(name: 'capacity') int? capacity,
    @JsonKey(name: 'tickets') List<dynamic>? tickets,
    @JsonKey(name: 'imageUrls') List<dynamic>? imageUrls,
    @JsonKey(name: 'visibility') String? visibility,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'socialLinks') SocialLinks? socialLinks,
    @JsonKey(name: 'paymentProviders') List<PaymentProvider>? paymentProviders,
    @JsonKey(name: 'eventType') String? eventType,
    @JsonKey(name: 'repeats') int? repeats,
    @JsonKey(name: 'currency') String? currency,
    @JsonKey(name: 'totalTicketsSold') int? totalTicketsSold,
    @JsonKey(name: 'ticketsVariation') String? ticketsVariation,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
    @JsonKey(name: 'checkinPersonnel') List<dynamic>? checkinPersonnel,
    @JsonKey(name: 'id') String? eventIdId,
  }) = _EventId;

  factory EventId.fromJson(Map<String, dynamic> json) => _$EventIdFromJson(json);
}

@freezed
class Date with _$Date {
  const factory Date({@JsonKey(name: 'start') DateTime? start, @JsonKey(name: 'end') DateTime? end}) = _Date;

  factory Date.fromJson(Map<String, dynamic> json) => _$DateFromJson(json);
}

@freezed
class EventIdLocation with _$EventIdLocation {
  const factory EventIdLocation({
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'coordinates') List<double>? coordinates,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'placeName') String? placeName,
  }) = _EventIdLocation;

  factory EventIdLocation.fromJson(Map<String, dynamic> json) => _$EventIdLocationFromJson(json);
}

@freezed
class PaymentProvider with _$PaymentProvider {
  const factory PaymentProvider({@JsonKey(name: 'type') String? type}) = _PaymentProvider;

  factory PaymentProvider.fromJson(Map<String, dynamic> json) => _$PaymentProviderFromJson(json);
}

@freezed
class SocialLinks with _$SocialLinks {
  const factory SocialLinks({
    @JsonKey(name: 'twitter') String? twitter,
    @JsonKey(name: 'instagram') String? instagram,
    @JsonKey(name: 'facebook') String? facebook,
    @JsonKey(name: 'website') String? website,
  }) = _SocialLinks;

  factory SocialLinks.fromJson(Map<String, dynamic> json) => _$SocialLinksFromJson(json);
}

@freezed
class UserId with _$UserId {
  const factory UserId({
    @JsonKey(name: 'location') UserIdLocation? location,
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'emailVerified') bool? emailVerified,
    @JsonKey(name: 'phoneVerified') bool? phoneVerified,
    @JsonKey(name: 'roles') List<String>? roles,
    @JsonKey(name: 'mfaEnabled') bool? mfaEnabled,
    @JsonKey(name: 'interests') List<String>? interests,
    @JsonKey(name: 'stripeOnboardingCompleted') bool? stripeOnboardingCompleted,
    @JsonKey(name: 'stripeDetailsSubmitted') bool? stripeDetailsSubmitted,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
    @JsonKey(name: 'fcmToken') String? fcmToken,
    @JsonKey(name: 'phone') String? phone,
    @JsonKey(name: 'bio') String? bio,
    @JsonKey(name: 'dateOfBirth') DateTime? dateOfBirth,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'picture') String? picture,
    @JsonKey(name: 'stripeAccountId') String? stripeAccountId,
  }) = _UserId;

  factory UserId.fromJson(Map<String, dynamic> json) => _$UserIdFromJson(json);
}

@freezed
class UserIdLocation with _$UserIdLocation {
  const factory UserIdLocation({
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'coordinates') List<double>? coordinates,
  }) = _UserIdLocation;

  factory UserIdLocation.fromJson(Map<String, dynamic> json) => _$UserIdLocationFromJson(json);
}
