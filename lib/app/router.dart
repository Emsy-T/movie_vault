import 'package:go_router/go_router.dart';

import '../features/home/screens/home_screen.dart';
import '../features/library/screens/library_screen.dart';
import '../features/collections/screens/collection_screen.dart';
import '../features/settings/screens/account_settings_screen.dart';
import '../features/search/screens/search_results_screen.dart';
import '../features/titles/screens/title_details_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/library',
      builder: (context, state) => const LibraryScreen(),
    ),
    GoRoute(
      path: '/collection',
      builder: (context, state) => const CollectionScreen(),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const AccountSettingsScreen(),
    ),
    GoRoute(
      path: '/search',
      builder: (context, state) => const SearchResultsScreen(),
    ),
    GoRoute(
      path: '/title',
      builder: (context, state) => const TitleDetailsScreen(),
    ),
  ],
);
