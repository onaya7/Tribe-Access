import 'package:freezed_annotation/freezed_annotation.dart';

part 'payout_model.freezed.dart';
part 'payout_model.g.dart';

@freezed
class Payoutmodel with _$Payoutmodel {
  const factory Payoutmodel({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'object') String? object,
    @JsonKey(name: 'amount') int? amount,
    @JsonKey(name: 'application_fee') dynamic applicationFee,
    @JsonKey(name: 'application_fee_amount') dynamic applicationFeeAmount,
    @JsonKey(name: 'arrival_date') int? arrivalDate,
    @JsonKey(name: 'automatic') bool? automatic,
    @JsonKey(name: 'balance_transaction') String? balanceTransaction,
    @JsonKey(name: 'created') int? created,
    @JsonKey(name: 'currency') String? currency,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'destination') String? destination,
    @JsonKey(name: 'failure_balance_transaction') dynamic failureBalanceTransaction,
    @JsonKey(name: 'failure_code') dynamic failureCode,
    @JsonKey(name: 'failure_message') dynamic failureMessage,
    @JsonKey(name: 'livemode') bool? livemode,
    @JsonKey(name: 'metadata') Metadata? metadata,
    @JsonKey(name: 'method') String? method,
    @JsonKey(name: 'original_payout') dynamic originalPayout,
    @JsonKey(name: 'payout_method') dynamic payoutMethod,
    @JsonKey(name: 'reconciliation_status') String? reconciliationStatus,
    @JsonKey(name: 'reversed_by') dynamic reversedBy,
    @JsonKey(name: 'source_type') String? sourceType,
    @JsonKey(name: 'statement_descriptor') dynamic statementDescriptor,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'trace_id') TraceId? traceId,
    @JsonKey(name: 'type') String? type,
  }) = _Payoutmodel;

  factory Payoutmodel.fromJson(Map<String, dynamic> json) => _$PayoutmodelFromJson(json);
}

@freezed
class Metadata with _$Metadata {
  const factory Metadata() = _Metadata;

  factory Metadata.fromJson(Map<String, dynamic> json) => _$MetadataFromJson(json);
}

@freezed
class TraceId with _$TraceId {
  const factory TraceId({@JsonKey(name: 'status') String? status, @JsonKey(name: 'value') String? value}) = _TraceId;

  factory TraceId.fromJson(Map<String, dynamic> json) => _$TraceIdFromJson(json);
}
