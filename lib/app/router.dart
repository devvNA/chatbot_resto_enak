import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/chat/presentation/pages/chat_page.dart';
import '../features/chat/presentation/pages/placeholder_pages.dart';
import '../features/chat/presentation/widgets/bottom_nav_bar.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'shell',
);

final goRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return ShellScaffold(child: child);
      },
      routes: [
        GoRoute(
          path: '/home',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: PlaceholderPage(
              title: 'Beranda Resto Enak',
              icon: Icons.home_outlined,
            ),
          ),
        ),
        GoRoute(
          path: '/menu',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: PlaceholderPage(
              title: 'Katalog Menu Enak',
              icon: Icons.menu_book_outlined,
            ),
          ),
        ),
        GoRoute(
          path: '/',
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: ChatPage()),
        ),
        GoRoute(
          path: '/profile',
          pageBuilder: (context, state) => const NoTransitionPage(
            child: PlaceholderPage(
              title: 'Profil Saya',
              icon: Icons.person_outlined,
            ),
          ),
        ),
      ],
    ),
  ],
);

class ShellScaffold extends StatelessWidget {
  final Widget child;

  const ShellScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    // Determine the current index based on the GoRouter location
    final String location = GoRouterState.of(context).uri.path;
    int currentIndex = 2; // Default to Chat page (/)

    if (location == '/home') {
      currentIndex = 0;
    } else if (location == '/menu') {
      currentIndex = 1;
    } else if (location == '/profile') {
      currentIndex = 3;
    }

    return Scaffold(
      body: child,
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/home');
              break;
            case 1:
              context.go('/menu');
              break;
            case 2:
              context.go('/');
              break;
            case 3:
              context.go('/profile');
              break;
          }
        },
      ),
    );
  }
}
