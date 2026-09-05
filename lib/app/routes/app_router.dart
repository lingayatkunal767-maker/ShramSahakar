import 'package:go_router/go_router.dart';
import '../../features/auth/views/welcome_view.dart';
import '../../features/home/views/worker_home_screen.dart';
import '../../features/auth/views/worker_account_created_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const WelcomeView(),
      ),
      GoRoute(
        path: '/worker-home',
        builder: (context, state) => const WorkerHomeScreen(),
      ),
      GoRoute(
        path: '/worker-account-created',
        builder: (context, state) => const WorkerAccountCreatedScreen(),
      ),
    ],
  );
}
