import 'package:go_router/go_router.dart';
import 'package:hello_app/presentation/screen/buttons_screen.dart';
import 'package:hello_app/presentation/screen/home/home_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: HomeScreen.name,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/buttons',
      name: ButtonsScreen.name,
      builder: (context, state) => const ButtonsScreen(),
    ),
  ],
);
