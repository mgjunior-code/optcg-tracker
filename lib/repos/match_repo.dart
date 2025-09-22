import 'package:isar/isar.dart';
import '../models/match_log.dart';

class MatchRepo {
  MatchRepo(this.isar);
  final Isar isar;

  Future<int> insert(MatchLog m) async {
    return await isar.writeTxn(() => isar.matchLogs.put(m));
  }

  Stream<List<MatchLog>> watchRecent({int limit = 200}) =>
      isar.matchLogs.where().sortByDateDesc().limit(limit).watch(fireImmediately: true);

  Future<List<MatchLog>> byDeck(int deckId) =>
      isar.matchLogs.where().filter().myDeckIdEqualTo(deckId).findAll();

  Future<void> delete(int id) async {
    await isar.writeTxn(() => isar.matchLogs.delete(id));
  }
}
