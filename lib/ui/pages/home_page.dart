import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OPTCG Tracker')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.add_box),
            title: const Text('Novo Torneio'),
            subtitle: const Text('Crie e registre as rodadas'),
            onTap: () => context.push('/tournament/new'),
          ),
          ListTile(
            leading: const Icon(Icons.emoji_events),
            title: const Text('Torneios'),
            subtitle: const Text('Veja e continue seus torneios'),
            onTap: () => context.push('/tournaments'),
          ),
          ListTile(
            leading: const Icon(Icons.bar_chart),
            title: const Text('Estatísticas'),
            subtitle: const Text('Winrate por Líder e histórico'),
            onTap: () => context.push('/stats'),
          ),
          ListTile(
            leading: const Icon(Icons.settings_backup_restore),
            title: const Text('Backup / Import'),
            subtitle: const Text('Exportar JSON / Importar JSON'),
            onTap: () => context.push('/settings'),
          ),
        ],
      ),
    );
  }
}
