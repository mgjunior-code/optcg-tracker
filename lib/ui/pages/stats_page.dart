import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:isar/isar.dart'; // ✅ necessário para .findAll(), .filter(), etc.
import '../../../data/isar_init.dart';
import '../../../models/round.dart';
import '../../../services/leader_catalog.dart';
import '../../../services/stats_service.dart';
import '../../../services/card_image_url.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Estatísticas')),
      body: FutureBuilder(
        future: IsarDb.open(),
        builder: (context, isarSnap) {
          if (isarSnap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!isarSnap.hasData) {
            return const Center(child: Text('Erro ao abrir o banco.'));
          }
          final isar = isarSnap.data!;

          return FutureBuilder<List<Leader>>(
            future: LeaderCatalog.load(),
            builder: (context, leadersSnap) {
              if (leadersSnap.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (!leadersSnap.hasData) {
                return const Center(child: Text('Não foi possível carregar líderes.'));
              }
              final leaders = leadersSnap.data!;
              final leaderById = {for (final l in leaders) l.id: l};

              return StreamBuilder<List<RoundEntry>>(
                // Observa a coleção e recarrega a lista completa
                stream: isar.roundEntrys
                    .watchLazy(fireImmediately: true)
                    .asyncMap((_) => isar.roundEntrys.where().anyId().findAll()),
                builder: (context, roundsSnap) {
                  if (!roundsSnap.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final rounds = roundsSnap.data!;
                  final stats = StatsService.computeByLeader(rounds);

                  if (stats.isEmpty) {
                    return const Center(child: Text('Sem partidas ainda.'));
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: stats.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, i) {
                      final st = stats[i];
                      final leader = leaderById[st.leaderId];
                      final imageUrl = leaderImageUrlFromId(st.leaderId);
                      final name = leader?.name ?? st.leaderId;

                      return ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: CachedNetworkImage(
                            imageUrl: imageUrl,
                            width: 48,
                            height: 48,
                            fit: BoxFit.cover,
                            errorWidget: (_, __, ___) => const Icon(Icons.image_not_supported),
                          ),
                        ),
                        title: Text(name),
                        subtitle: Text(
                          'Jogos: ${st.games} • Vitórias: ${st.wins} • Empates: ${st.draws} • Derrotas: ${st.losses}',
                        ),
                        trailing: Text('${st.winrate.toStringAsFixed(1)}%'),
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (_) => _LeaderHistoryPage(
                              leaderId: st.leaderId,
                              leaderName: name,
                            ),
                          ));
                        },
                      );
                    },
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

class _LeaderHistoryPage extends StatelessWidget {
  final String leaderId;
  final String leaderName;

  const _LeaderHistoryPage({
    required this.leaderId,
    required this.leaderName,
  });

  @override
  Widget build(BuildContext context) {
    final image = leaderImageUrlFromId(leaderId);

    return Scaffold(
      appBar: AppBar(title: Text('Histórico — $leaderName')),
      body: FutureBuilder(
        future: IsarDb.open(),
        builder: (context, isarSnap) {
          if (isarSnap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!isarSnap.hasData) {
            return const Center(child: Text('Erro ao abrir o banco.'));
          }
          final isar = isarSnap.data!;

          return StreamBuilder<List<RoundEntry>>(
            stream: isar.roundEntrys
                .watchLazy(fireImmediately: true)
                .asyncMap((_) => isar.roundEntrys
                    .filter()
                    .myLeaderIdEqualTo(leaderId)
                    .findAll()),
            builder: (context, snap) {
              if (!snap.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final items = [...snap.data!];
              items.sort((a, b) {
                final t = a.tournamentId.compareTo(b.tournamentId);
                if (t != 0) return t;
                return a.roundNumber.compareTo(b.roundNumber);
              });

              if (items.isEmpty) {
                return const Center(child: Text('Sem partidas com esse líder.'));
              }

              return ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final r = items[i];
                  return ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CachedNetworkImage(
                        imageUrl: image,
                        width: 48,
                        height: 48,
                        fit: BoxFit.cover,
                        errorWidget: (_, __, ___) => const Icon(Icons.image_not_supported),
                      ),
                    ),
                    title: Text('Torneio #${r.tournamentId} • Rodada ${r.roundNumber}'),
                    subtitle: Text(
                      'Resultado: ${r.outcome.name} • Início: ${r.start.name} • Dado: ${r.wonCoinFlip ? "Ganhei" : "Perdi"}',
                    ),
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
