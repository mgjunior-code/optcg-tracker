import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:isar/isar.dart';
import '../../../data/isar_init.dart';
import '../../../repos/round_repo.dart';
import '../../../repos/tournament_repo.dart';
import '../../../models/round.dart';
import '../../../models/tournament.dart';
import '../../../services/leader_catalog.dart';
import '../../../services/card_image_url.dart';

class TournamentDetailPage extends StatelessWidget {
  final int tournamentId;
  const TournamentDetailPage({super.key, required this.tournamentId});

  @override
  Widget build(BuildContext context) {
    final dateFmt = DateFormat('dd/MM/yyyy');

    return Scaffold(
      appBar: AppBar(
        title: FutureBuilder<Isar>(
          future: IsarDb.open(),
          builder: (context, isarSnap) {
            if (isarSnap.connectionState != ConnectionState.done || !isarSnap.hasData) {
              return const Text('Tournament');
            }
            final tRepo = TournamentRepo(isarSnap.data!);
            return FutureBuilder<Tournament?>(
              future: tRepo.byId(tournamentId),
              builder: (context, tSnap) {
                final t = tSnap.data;
                return Text(t?.name ?? 'Tournament');
              },
            );
          },
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (Navigator.canPop(context)) {
              context.pop();
            } else {
              context.go('/tournaments');
            }
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/tournament/$tournamentId/add-round'),
        child: const Icon(Icons.add),
      ),
      body: FutureBuilder<Isar>(
        future: IsarDb.open(),
        builder: (context, isarSnap) {
          if (isarSnap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!isarSnap.hasData) {
            return const Center(child: Text('Failed to open database.'));
          }
          final isar = isarSnap.data!;
          final roundRepo = RoundRepo(isar);
          final tRepo = TournamentRepo(isar);

          return FutureBuilder<Tournament?>(
            future: tRepo.byId(tournamentId),
            builder: (context, tSnap) {
              final tournament = tSnap.data;

              return Column(
                children: [
                  _LeaderBanner(tournament: tournament, dateFmt: dateFmt),
                  const SizedBox(height: 8),
                  Expanded(
                    child: StreamBuilder<List<RoundEntry>>(
                      stream: roundRepo.watchByTournament(tournamentId),
                      builder: (context, s) {
                        final rounds = s.data ?? [];
                        if (rounds.isEmpty) {
                          return const Center(
                            child: Text('No rounds yet. Tap + to add.'),
                          );
                        }
                        return ListView.builder(
                          padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
                          itemCount: rounds.length,
                          itemBuilder: (context, i) {
                            final r = rounds[i];
                            return FutureBuilder(
                              future: Future.wait([
                                LeaderCatalog.findById(r.myLeaderId),
                                LeaderCatalog.findById(r.oppLeaderId),
                              ]),
                              builder: (context, snapL) {
                                final my  = (snapL.data?[0]);
                                final opp = (snapL.data?[1]);

                                final myImage  = leaderImageUrlFromId(r.myLeaderId);
                                final oppImage = leaderImageUrlFromId(r.oppLeaderId);

                                return _RoundCard(
                                  roundNumber: r.roundNumber,
                                  outcome: r.outcome,
                                  start: r.start,
                                  wonCoin: r.wonCoinFlip,
                                  myLeaderName: my?.name ?? r.myLeaderId,
                                  oppLeaderName: opp?.name ?? r.oppLeaderId,
                                  myImageUrl: myImage,
                                  oppImageUrl: oppImage,
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

/// Banner with date and background using the tournament leader colors
class _LeaderBanner extends StatelessWidget {
  final Tournament? tournament;
  final DateFormat dateFmt;
  const _LeaderBanner({required this.tournament, required this.dateFmt});

  Color _map(String c) {
    switch (c.toLowerCase()) {
      case 'red':    return const Color(0xFFB71C1C);
      case 'green':  return const Color(0xFF2E7D32);
      case 'blue':   return const Color(0xFF1565C0);
      case 'purple': return const Color(0xFF6A1B9A);
      case 'black':  return const Color(0xFF000000);
      case 'yellow': return const Color(0xFFF9A825);
      default:       return const Color(0xFF424242);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = tournament;
    final myLeaderId = t?.myLeaderId;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      child: FutureBuilder<Leader?>(
        future: myLeaderId == null ? Future.value(null) : LeaderCatalog.findById(myLeaderId),
        builder: (context, snap) {
          final leader = snap.data;
          final colors = leader?.colors ?? const <String>[];
          final bgColors = colors.isEmpty
              ? [const Color(0xFF1A1A1A), const Color(0xFF1A1A1A)]
              : (colors.length == 1
                  ? [_map(colors.first), _map(colors.first)]
                  : [_map(colors.first), _map(colors[1])]);

          final dateStr = t != null ? dateFmt.format(t.date.toLocal()) : '';
          final name = leader?.name ?? 'Leader not set';
          final code = (myLeaderId ?? '').split('_').first;

          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: bgColors,
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CachedNetworkImage(
                    imageUrl: myLeaderId == null ? '' : leaderImageUrlFromId(myLeaderId),
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) => const Icon(Icons.image_not_supported, size: 40),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DefaultTextStyle.merge(
                    style: const TextStyle(color: Colors.white),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          const Icon(Icons.event, size: 16, color: Colors.white),
                          const SizedBox(width: 6),
                          Text(dateStr, style: const TextStyle(fontWeight: FontWeight.w600)),
                        ]),
                        const SizedBox(height: 6),
                        Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                        if (code.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(code, style: const TextStyle(fontSize: 12, color: Colors.white70)),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Round card with clear info and right-aligned dice + outcome pill, both
/// vertically centered. Uses minHeight (no fixed height) to avoid overflow.
class _RoundCard extends StatelessWidget {
  final int roundNumber;
  final Outcome outcome;
  final Start start;
  final bool wonCoin;
  final String myLeaderName;
  final String oppLeaderName;
  final String myImageUrl;
  final String oppImageUrl;

  const _RoundCard({
    required this.roundNumber,
    required this.outcome,
    required this.start,
    required this.wonCoin,
    required this.myLeaderName,
    required this.oppLeaderName,
    required this.myImageUrl,
    required this.oppImageUrl,
  });

  Color _outcomeColor(BuildContext context) {
    switch (outcome) {
      case Outcome.win:
        return Colors.greenAccent.shade400;
      case Outcome.loss:
        return Colors.redAccent.shade200;
      case Outcome.draw:
        return Colors.amber.shade400;
    }
  }

  String _outcomeText() {
    switch (outcome) {
      case Outcome.win:
        return 'WIN';
      case Outcome.loss:
        return 'LOSS';
      case Outcome.draw:
        return 'DRAW';
    }
  }

  @override
  Widget build(BuildContext context) {
    final diceColor = wonCoin
        ? Theme.of(context).colorScheme.secondary
        : Theme.of(context).colorScheme.onSurface.withOpacity(0.28);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 88), // ✅ evita overflow
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // My leader image
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: myImageUrl,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) => const Icon(Icons.image_not_supported),
                ),
              ),
              const SizedBox(width: 12),

              // Text block (grows as needed)
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min, // ✅ só o necessário
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title line
                    Text('Round $roundNumber', style: const TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    // Names
                    Text('Me: $myLeaderName',
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 2),
                    Text('Opp: $oppLeaderName',
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Text('Start: ${start.name}', style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // Right cluster: dice + outcome pill (side-by-side), centered vertically
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FittedBox(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Tooltip(
                          message: wonCoin ? 'Won the coin flip' : 'Lost the coin flip',
                          child: Icon(Icons.casino, size: 22, color: diceColor),
                        ),
                        const SizedBox(width: 8),
                        _OutcomePill(
                          text: _outcomeText(),
                          color: _outcomeColor(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(width: 12),

              // Opp leader image
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: oppImageUrl,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) => const Icon(Icons.image_not_supported),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OutcomePill extends StatelessWidget {
  final String text;
  final Color color;
  const _OutcomePill({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: color,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
