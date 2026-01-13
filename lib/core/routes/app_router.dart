import 'package:go_router/go_router.dart';
import 'package:mixinenum/core/routes/app_routes.dart';
import 'package:mixinenum/features/user/presentaion/pages/contact_page.dart';
import 'package:mixinenum/features/user/presentaion/pages/detail_page.dart';
import 'package:mixinenum/features/user/presentaion/pages/settings_page.dart';
import 'package:mixinenum/home_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(path: AppRoutes.home, builder: (context, state) => HomePage()),
      GoRoute(
        path: AppRoutes.contact,
        builder: (context, state) => ContactPage(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => SettingsPage(),
      ),
      GoRoute(
        path: '/user/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return DetailPage(id: id);
        },
      ),
    ],
  );
}
