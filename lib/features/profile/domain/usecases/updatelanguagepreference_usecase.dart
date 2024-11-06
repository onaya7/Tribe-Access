import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/profile/domain/repositories/profile_repository.dart';

class UpdateLanguagePreferenceParams extends Equatable {
  const UpdateLanguagePreferenceParams({
    required this.languagePreference,
  });
  final String languagePreference;

  @override
  List<Object> get props => [languagePreference];
}

@lazySingleton
class UpdateLanguagePreferenceUsecase
    extends UseCase<bool, UpdateLanguagePreferenceParams> {
  UpdateLanguagePreferenceUsecase({
    required this.repository,
  });
  final ProfileRepository repository;

  @override
  Future<Either<Failure, bool>> call(UpdateLanguagePreferenceParams params) {
    return repository.updateLanguagePreference(
      languagePreference: params.languagePreference,
    );
  }
}
