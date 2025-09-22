import 'package:isar/isar.dart';
import '../models/tournament.dart';

class TournamentRepo {
  TournamentRepo(this.isar);
  final Isar isar;

  Future<int> upsert(Tournament t) async {
    return isar.writeTxn(() => isar.tournaments.put(t));
  }

  Stream<List<Tournament>> watchAll() =>
      isar.tournaments.where().sortByDateDesc().watch(fireImmediately: true);

  Future<List<Tournament>> all() =>
      isar.tournaments.where().sortByDateDesc().findAll();

  Future<Tournament?> byId(int id) => isar.tournaments.get(id);

  Future<void> setMyLeader(int tournamentId, String leaderId) async {
    await isar.writeTxn(() async {
      final t = await isar.tournaments.get(tournamentId);
      if (t == null) return;
      t.myLeaderId = leaderId;
      await isar.tournaments.put(t);
    });
  }

  Future<void> delete(int id) async {
    await isar.writeTxn(() => isar.tournaments.delete(id));
  }
}
