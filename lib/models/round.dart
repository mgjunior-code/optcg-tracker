import 'package:isar/isar.dart';

part 'round.g.dart';

enum Start { unknown, first, second }
enum Outcome { draw, win, loss }

@collection
class RoundEntry {
  Id id = Isar.autoIncrement;

  @Index()
  late int tournamentId;

  int roundNumber = 1;

  // IDs de líder (string) conforme nosso catálogo (leaders.json)
  late String myLeaderId;        // ex.: "OP01-001_Zoro" (id amigável)
  late String oppLeaderId;       // idem

  bool wonCoinFlip = false;      
  @enumerated// ganhou no dado?
  Start start = Start.unknown;
  @enumerated   // foi primeiro/segundo?
  Outcome outcome = Outcome.win; // ganhou/perdeu/empate

  String? notes;
}
