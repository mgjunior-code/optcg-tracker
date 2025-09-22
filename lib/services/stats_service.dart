import 'package:collection/collection.dart';
import '../models/round.dart';

class LeaderStats {
  final String leaderId;
  final int games;
  final int wins;
  final int losses;
  final int draws;

  double get winrate => games == 0 ? 0 : (wins / games) * 100.0;

  LeaderStats({
    required this.leaderId,
    required this.games,
    required this.wins,
    required this.losses,
    required this.draws,
  });
}

class StatsService {
  static List<LeaderStats> computeByLeader(List<RoundEntry> rounds) {
    final groups = groupBy(rounds, (r) => r.myLeaderId);
    return groups.entries.map((e) {
      final list = e.value;
      final wins = list.where((r) => r.outcome == Outcome.win).length;
      final losses = list.where((r) => r.outcome == Outcome.loss).length;
      final draws = list.where((r) => r.outcome == Outcome.draw).length;
      return LeaderStats(
        leaderId: e.key,
        games: list.length,
        wins: wins,
        losses: losses,
        draws: draws,
      );
    }).toList()
      ..sort((a, b) => b.winrate.compareTo(a.winrate));
  }
}
