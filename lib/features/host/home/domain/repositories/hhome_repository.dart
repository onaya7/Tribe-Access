import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/host/home/data/models/hostdashboard_model.dart';

// ignore: one_member_abstracts
abstract class HHomeRepository {
  Future<Either<Failure, HostDashboardModel>> getHostDashboard();
}
