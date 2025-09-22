import 'package:isar/isar.dart';

part 'deck.g.dart';

@collection
class Deck {
  Id id = Isar.autoIncrement;

  late String name;              // ex.: "Red Luffy"
  String? leader;                // ex.: "Luffy"
  List<String> colors = [];      // ex.: ["Red","Black"]
  int format = 0;                // 0=Standard (ajuste se quiser)
  DateTime createdAt = DateTime.now();
  DateTime? updatedAt;
}
