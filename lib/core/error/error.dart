import 'package:freezed_annotation/freezed_annotation.dart';

part 'error.freezed.dart';

@freezed
class TribeException with _$TribeException implements Exception {
  /// thrown when there is a problem with the server
  const factory TribeException.server(String message) = _$TribeExceptionServer;

  /// thrown when there is no internet
  const factory TribeException.noInternet() = _$TribeExceptionNoInternet;

  /// thrown when there is a problem with the app
  const factory TribeException.app(String? message) = _$TribeExceptionApp;

  /// thrown when the error is unknown
  const factory TribeException.unknown() = _$TribeExceptionUnknown;
}
