import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mixinenum/core/routes/app_routes.dart';
import 'package:mixinenum/features/user/presentaion/blocs/user_bloc.dart';
import 'package:mixinenum/features/user/presentaion/blocs/user_event.dart';
import 'package:mixinenum/features/user/presentaion/blocs/user_state.dart';

enum AppTheme { light, dark, system }

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ScrollController _scrollController;
  @override
  void initState() {
    super.initState();
    // Add initial event after the first frame to ensure context has access to Bloc
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserBloc>().add(FetchUsersEvent());
    });
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final userBloc = context.read<UserBloc>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (!userBloc.isFetching && !userBloc.hasReachedMax) {
        userBloc.add(FetchUsersEvent());
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // AppTheme currentTheme = AppTheme.dark;
    return Scaffold(
      appBar: AppBar(),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(color: Colors.green),
              child: Icon(Icons.person, size: 80, color: Colors.white),
            ),
            SizedBox(height: 10),

            ListTile(
              onTap: () {
                Navigator.of(context).pop();
                context.push(AppRoutes.contact);
              },
              title: Text("Contact"),
            ),
            ListTile(
              onTap: () {
                Navigator.of(context).pop();
                //context.go(AppRoutes.settings);
                context.push(AppRoutes.settings);
              },
              title: Text("Settings"),
            ),
          ],
        ),
      ),
      body: BlocBuilder<UserBloc, UserState>(
        builder: (context, state) {
          if (state is UserLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is UserLoaded) {
            return ListView.builder(
              controller: _scrollController,
              itemCount: state.users.length,
              // state.users.length + 1,
              itemBuilder: (context, index) {
                // if (index == state.users.length) {
                //   return state.hasReachedMax
                //       ? SizedBox(height: 50)
                //       : Center(child: CircularProgressIndicator());
                // }

                final user = state.users[index];
                return ListTile(
                  onTap: () {
                    context.push(AppRoutes.userDetail(user.id));
                  },
                  title: Text(user.address.street),
                  subtitle: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Lat ${user.address.geo.lat}"),
                      Text(" Lng ${user.address.geo.lng}"),
                    ],
                  ),
                );
              },
            );
          }
          if (state is UserError) {
            return Center(child: Text(state.msz));
          }
          return SizedBox();
        },
      ),
    );
  }
}
