import 'package:isar/isar.dart';

part 'tournament.g.dart';

@collection
class Tournament {
  Id id = Isar.autoIncrement;

  late String name;              // ex.: "Fortaleza Jogos"
  DateTime date = DateTime.now();
  String? location;              // opcional
  String? notes;                 // opcional

  /// Líder escolhido para este torneio (definido na 1ª rodada)
  String? myLeaderId;            // ex.: "OP01-003_Monkey_D_Luffy"
}
