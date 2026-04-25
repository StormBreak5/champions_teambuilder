import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/team_builder/presentation/pages/pokemon_architect_page.dart';
import '../../features/team_builder/presentation/pages/team_roster_page.dart';

/// Provider do roteador principal do app.
final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const TeamRosterPage(),
      ),
      GoRoute(
        path: '/architect',
        name: 'architect',
        builder: (context, state) => const PokemonArchitectPage(),
      ),
    ],
  );
});
