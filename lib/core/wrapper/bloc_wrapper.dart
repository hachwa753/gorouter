import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mixinenum/core/routes/app_router.dart';
import 'package:mixinenum/features/user/data/datasources/user_api_service.dart';
import 'package:mixinenum/features/user/data/repo/user_repo_impl.dart';
import 'package:mixinenum/features/user/presentaion/blocs/user_bloc.dart';

class BlocWrapper extends StatelessWidget {
  const BlocWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => UserBloc(UserRepoImpl(UserApiService())),
        ),
        BlocProvider(
          create: (context) => UserBloc(UserRepoImpl(UserApiService())),
        ),
      ],
      child: MaterialApp.router(routerConfig: AppRouter.router),
    );
  }
}
