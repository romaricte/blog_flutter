
import 'package:go_router/go_router.dart';
import 'package:myapp/features/home/presentation/pages/home_page.dart';
import 'package:myapp/features/tasks/presentation/pages/tasks_page.dart';

class AppRouter {
 static final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/tasks',
      builder: (context, state) => const TasksPage(),
    ),
  ],
);
}

