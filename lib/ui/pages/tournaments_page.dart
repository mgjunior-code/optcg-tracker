import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../data/isar_init.dart';
import '../../../repos/tournament_repo.dart';
import '../../../models/tournament.dart';

class TournamentsPage extends StatelessWidget {
  const TournamentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Torneios'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/tournament/new'),
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder(
        future: IsarDb.open(),
        builder: (context, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final repo = TournamentRepo(snap.data!);
          return StreamBuilder<List<Tournament>>(
            stream: repo.watchAll(),
            builder: (context, s) {
              final list = s.data ?? [];
              if (list.isEmpty) return const Center(child: Text('No tournaments yet. Tap + to create one'));
              return ListView.separated(
                itemCount: list.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, i) {
                  final t = list[i];
                  return ListTile(
                    title: Text(t.name),
                    subtitle: Text('${t.date.toLocal()}'),
                    onTap: () => context.push('/tournament/${t.id}'),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
