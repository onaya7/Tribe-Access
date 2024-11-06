import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/logger.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    // getdetails();
  }

  Future<void> getdetails() async {
    final localDataStorage = sl<LocalDataStorage>();
    final user = await localDataStorage.getUserDetails();
    final accessToken = await localDataStorage.getAccessToken();
    logger.d(user);
    logger.d(accessToken);
    return;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final user = context.watch<ProfileBloc>().state.user;
    logger.d(user);
    return CustomScaffold(
      body: Center(
        child: Text(l10n.home),
      ),
    );
  }
}
