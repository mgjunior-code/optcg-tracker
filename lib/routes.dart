import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'ui/pages/home_page.dart';
import 'ui/pages/tournaments_page.dart';
import 'ui/pages/tournament_form_page.dart';
import 'ui/pages/tournament_detail_page.dart';
import 'ui/pages/round_form_page.dart';
import 'ui/pages/stats_page.dart';
import 'ui/pages/settings_page.dart';

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => const HomePage()),
    GoRoute(path: '/tournaments', builder: (_, __) => TournamentsPage()), // <- sem const
    GoRoute(path: '/tournament/new', builder: (_, __) => const TournamentFormPage()),
    GoRoute(path: '/tournament/:id', builder: (_, s) {
      final id = int.parse(s.pathParameters['id']!);
      return TournamentDetailPage(tournamentId: id);
    }),
    GoRoute(path: '/tournament/:id/add-round', builder: (_, s) {
      final id = int.parse(s.pathParameters['id']!);
      return RoundFormPage(tournamentId: id);
    }),
    GoRoute(path: '/stats', builder: (_, __) => const StatsPage()),
    GoRoute(path: '/settings', builder: (_, __) => const SettingsPage()),
  ],
);
