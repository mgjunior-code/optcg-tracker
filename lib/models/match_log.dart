import 'package:isar/isar.dart';

part 'match_log.g.dart';

enum CoinFlip { none, heads, tails }
enum Start { unknown, first, second }
enum Outcome { draw, win, loss }

@collection
class MatchLog {
  Id id = Isar.autoIncrement;

  late DateTime date;

  @Index()
  late int myDeckId; // <--- indexa o próprio campo

  String? opponentDeckName;
  String? opponentLeader;

  int coinFlip = CoinFlip.none.index;
  int start = Start.unknown.index;
  int outcome = Outcome.win.index;

  String? score;   // "2-1"
  String? notes;
}
