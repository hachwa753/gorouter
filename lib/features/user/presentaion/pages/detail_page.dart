import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mixinenum/features/user/data/datasources/user_api_service.dart';
import 'package:mixinenum/features/user/data/repo/user_repo_impl.dart';
import 'package:mixinenum/features/user/presentaion/blocs/user_detail_bloc.dart';
import 'package:mixinenum/features/user/presentaion/blocs/user_event.dart';
import 'package:mixinenum/features/user/presentaion/blocs/user_state.dart';

class DetailPage extends StatelessWidget {
  final int id;
  const DetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(id.toString())),

      // appBar: AppBar(title: Text(user.address.street)),
      // body: Center(child: Text(user.address.street)),
      body: BlocProvider(
        create:
            (context) =>
                UserDetailBloc(UserRepoImpl(UserApiService()))
                  ..add(FetchUserById(id)),
        child: BlocBuilder<UserDetailBloc, UserState>(
          builder: (context, state) {
            if (state is UserByIdLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is UserByIdLoaded) {
              final user = state.user;
              return Padding(
                padding: const EdgeInsets.all(25.0),
                child: Column(
                  children: [
                    Text(user.address.street, style: TextStyle(fontSize: 20)),
                    Text(user.address.city, style: TextStyle(fontSize: 19)),
                  ],
                ),
              );
            }
            if (state is UserByIdError) {
              return Center(child: Text(state.msz));
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
