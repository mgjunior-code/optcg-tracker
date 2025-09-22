import 'package:isar/isar.dart';
import '../models/round.dart';

class RoundRepo {
  RoundRepo(this.isar);
  final Isar isar;

  Future<int> upsert(RoundEntry r) async {
    return isar.writeTxn(() => isar.roundEntrys.put(r));
  }

  // ✅ Observa mudanças na coleção e recarrega apenas as rodadas do torneio
  Stream<List<RoundEntry>> watchByTournament(int tournamentId) {
    return isar.roundEntrys
        .watchLazy(fireImmediately: true)
        .asyncMap((_) async {
          final list = await isar.roundEntrys
              .filter()
              .tournamentIdEqualTo(tournamentId)
              .findAll();
          list.sort((a, b) => a.roundNumber.compareTo(b.roundNumber));
          return list;
        });
  }

  Future<List<RoundEntry>> byLeader(String myLeaderId) =>
      isar.roundEntrys.filter().myLeaderIdEqualTo(myLeaderId).findAll();

  Future<void> delete(int id) async {
    await isar.writeTxn(() => isar.roundEntrys.delete(id));
  }
}
