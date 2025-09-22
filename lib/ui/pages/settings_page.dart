import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_selector/file_selector.dart';
import 'package:isar/isar.dart';
import '../../../data/isar_init.dart';
import '../../../services/backup_service.dart';
import '../../../services/remote_card_sources.dart';
import '../../../services/leader_catalog.dart';
import '../../../models/round.dart';
import '../../../models/tournament.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Future<bool> _confirmDanger(BuildContext context, String title, String body) async {
    final controller = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(body),
            const SizedBox(height: 12),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Type DELETE to confirm:', style: TextStyle(fontSize: 12)),
            ),
            const SizedBox(height: 4),
            TextField(controller: controller, autofocus: true),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim().toUpperCase() == 'DELETE'),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
    return ok ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ==== BACKUP ====
          const Text('Backup', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          FilledButton.icon(
            icon: const Icon(Icons.cloud_upload),
            label: const Text('Export backup (JSON)'),
            onPressed: () async {
              final isar = await IsarDb.open();
              final service = BackupService(isar);
              await service.exportJson();
            },
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            icon: const Icon(Icons.cloud_download),
            label: const Text('Import backup (JSON)'),
            onPressed: () async {
              final typeGroup = const XTypeGroup(label: 'json', extensions: ['json']);
              final file = await openFile(acceptedTypeGroups: [typeGroup]);
              if (file == null) return;
              final isar = await IsarDb.open();
              final service = BackupService(isar);
              await service.importJson(File(file.path));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Backup imported successfully.')),
                );
              }
            },
          ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 8),

          // ==== LEADER CATALOG ====
          const Text('Leader catalog', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          FilledButton.icon(
            icon: const Icon(Icons.sync),
            label: const Text('Update leaders (online)'),
            onPressed: () async {
              try {
                final n = await ApiTcgClient.refreshLeadersToCache();
                await LeaderCatalog.clearMemoryCache();
                await LeaderCatalog.reloadFromDisk();
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Catalog updated: $n leaders.')),
                );
              } catch (e) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Failed to update: $e')),
                );
              }
            },
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            icon: const Icon(Icons.cleaning_services),
            label: const Text('Clear leaders cache'),
            onPressed: () async {
              await LeaderCatalog.deleteDiskCache();
              await LeaderCatalog.clearMemoryCache();
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Leader cache cleared.')),
              );
            },
          ),

          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 8),

          // ==== DANGER ZONE ====
          const Text('Danger zone', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.red)),
          const SizedBox(height: 8),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
            icon: const Icon(Icons.delete_forever),
            label: const Text('Delete tournaments & rounds'),
            onPressed: () async {
              final ok = await _confirmDanger(
                context,
                'Delete tournaments & rounds?',
                'This will remove ALL saved tournaments and rounds.',
              );
              if (!ok) return;
              final isar = await IsarDb.open();
              await isar.writeTxn(() async {
                await isar.collection<RoundEntry>().clear();
                await isar.collection<Tournament>().clear();
              });
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Tournaments and rounds deleted.')),
              );
            },
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            icon: const Icon(Icons.delete_sweep),
            label: const Text('Reset ALL (clear Isar database)'),
            onPressed: () async {
              final ok = await _confirmDanger(
                context,
                'Reset ALL?',
                'This clears ALL collections from the database (irreversible).',
              );
              if (!ok) return;
              final isar = await IsarDb.open();
              await isar.writeTxn(() async {
                await isar.clear(); // clears all collections
              });
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Database cleared.')),
              );
            },
          ),
        ],
      ),
    );
  }
}
