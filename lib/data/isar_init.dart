import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/tournament.dart';
import '../models/round.dart';

class IsarDb {
  static Isar? _instance;

  static Future<Isar> open() async {
    if (_instance != null && _instance!.isOpen) return _instance!;
    final dir = await getApplicationDocumentsDirectory();
    _instance = await Isar.open(
      [TournamentSchema, RoundEntrySchema],
      directory: dir.path,
      inspector: true,
    );
    return _instance!;
  }
}
