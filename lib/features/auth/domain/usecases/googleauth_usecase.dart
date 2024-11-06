import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';
import 'package:tribe/features/auth/domain/repositories/auth_repository.dart';

class GoogleAuthParams extends Equatable {
  const GoogleAuthParams({
    required this.email,
    required this.googleId,
    required this.name,
    required this.picture,
  });
  final String email;
  final String googleId;
  final String name;
  final String picture;

  @override
  List<Object> get props => [email, googleId, name, picture];
}

@lazySingleton
class GoogleAuthUsecase extends UseCase<AuthModel, GoogleAuthParams> {
  GoogleAuthUsecase({
    required this.repository,
  });
  final AuthRepository repository;

  @override
  Future<Either<Failure, AuthModel>> call(GoogleAuthParams params) {
    return repository.googleAuth(
      email: params.email,
      googleId: params.googleId,
      name: params.name,
      picture: params.picture,
    );
  }
}
