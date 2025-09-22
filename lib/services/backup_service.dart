import 'dart:convert';
import 'dart:io';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/tournament.dart';
import '../models/round.dart';

class BackupService {
  BackupService(this.isar);
  final Isar isar;

  Future<File> exportJson() async {
    final tournaments = await isar.tournaments.where().findAll();
    final rounds = await isar.roundEntrys.where().findAll();

    final payload = {
      'version': 2,
      'exportedAt': DateTime.now().toIso8601String(),
      'tournaments': tournaments.map((t) => {
        'id': t.id,
        'name': t.name,
        'date': t.date.toIso8601String(),
        'location': t.location,
        'notes': t.notes,
      }).toList(),
      'rounds': rounds.map((r) => {
        'id': r.id,
        'tournamentId': r.tournamentId,
        'roundNumber': r.roundNumber,
        'myLeaderId': r.myLeaderId,
        'oppLeaderId': r.oppLeaderId,
        'wonCoinFlip': r.wonCoinFlip,
        'start': r.start.index,
        'outcome': r.outcome.index,
        'notes': r.notes,
      }).toList(),
    };

    final dir = await getApplicationDocumentsDirectory();
    final name = 'optcg_backup_${DateTime.now().toIso8601String().replaceAll(":", "-")}.json';
    final file = File('${dir.path}/$name');
    await file.writeAsString(const JsonEncoder.withIndent('  ').convert(payload));

    await Share.shareXFiles([XFile(file.path)], text: 'OPTCG Tracker Backup');
    return file;
  }

  Future<void> importJson(File file) async {
    final content = await file.readAsString();
    final data = jsonDecode(content) as Map<String, dynamic>;

    final tournaments = (data['tournaments'] as List? ?? []).map((e) {
      final m = e as Map<String, dynamic>;
      final t = Tournament()
        ..id = (m['id'] as num?)?.toInt() ?? Isar.autoIncrement
        ..name = m['name'] as String
        ..date = DateTime.tryParse(m['date'] ?? '') ?? DateTime.now()
        ..location = m['location'] as String?
        ..notes = m['notes'] as String?;
      return t;
    }).toList();

    final rounds = (data['rounds'] as List? ?? []).map((e) {
      final m = e as Map<String, dynamic>;
      final r = RoundEntry()
        ..id = (m['id'] as num?)?.toInt() ?? Isar.autoIncrement
        ..tournamentId = (m['tournamentId'] as num).toInt()
        ..roundNumber = (m['roundNumber'] as num?)?.toInt() ?? 1
        ..myLeaderId = m['myLeaderId'] as String
        ..oppLeaderId = m['oppLeaderId'] as String
        ..wonCoinFlip = (m['wonCoinFlip'] as bool?) ?? false
        ..start = Start.values[(m['start'] as num?)?.toInt() ?? 0]
        ..outcome = Outcome.values[(m['outcome'] as num?)?.toInt() ?? 1]
        ..notes = m['notes'] as String?;
      return r;
    }).toList();

    await isar.writeTxn(() async {
      await isar.tournaments.putAll(tournaments);
      await isar.roundEntrys.putAll(rounds);
    });
  }
}
