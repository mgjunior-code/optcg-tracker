import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:isar/isar.dart';
import '../../../data/isar_init.dart';
import '../../../repos/round_repo.dart';
import '../../../repos/tournament_repo.dart';
import '../../../models/round.dart';
import '../../../models/tournament.dart';
import '../../../services/leader_catalog.dart';
import '../../../services/remote_card_sources.dart';

class RoundFormPage extends StatefulWidget {
  final int tournamentId;
  const RoundFormPage({super.key, required this.tournamentId});

  @override
  State<RoundFormPage> createState() => _RoundFormPageState();
}

class _RoundFormPageState extends State<RoundFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _roundCtrl = TextEditingController(text: '1');

  String? _myLeaderId;
  String? _oppLeaderId;
  bool _wonCoin = false;
  Start _start = Start.first;
  Outcome _outcome = Outcome.win;
  String? _notes;

  List<Leader> _leaders = [];
  Tournament? _tournament;
  bool _loadingLeaders = true;

  @override
  void initState() {
    super.initState();
    _loadScreenData();
  }

  Future<void> _loadScreenData() async {
    final isar = await IsarDb.open();

    final tRepo = TournamentRepo(isar);
    final t = await tRepo.byId(widget.tournamentId);

    try {
      await ApiTcgClient.ensureLeadersCachePopulated();
    } catch (_) {}
    var leaders = await LeaderCatalog.reloadFromDisk();
    if (leaders.isEmpty) leaders = await LeaderCatalog.load();

    final rounds = await isar.roundEntrys
        .filter()
        .tournamentIdEqualTo(widget.tournamentId)
        .findAll();
    int next = 1;
    if (rounds.isNotEmpty) {
      rounds.sort((a, b) => b.roundNumber.compareTo(a.roundNumber));
      next = rounds.first.roundNumber + 1;
    }

    if (!mounted) return;
    setState(() {
      _tournament = t;
      _leaders = leaders..sort((a, b) => a.name.compareTo(b.name));
      _roundCtrl.text = next.toString();
      _myLeaderId = t?.myLeaderId;
      _loadingLeaders = false;
    });
  }

  @override
  void dispose() {
    _roundCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasFixedMyLeader = (_tournament?.myLeaderId != null);

    return Scaffold(
      appBar: AppBar(title: const Text('New Round')),
      body: _loadingLeaders
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _roundCtrl,
                              decoration: const InputDecoration(labelText: 'Round number'),
                              keyboardType: TextInputType.number,
                              validator: (v) => (int.tryParse(v ?? '') == null) ? 'Invalid number' : null,
                            ),
                            const SizedBox(height: 16),

                            if (hasFixedMyLeader)
                              FutureBuilder<Leader?>(
                                future: LeaderCatalog.findById(_tournament!.myLeaderId!),
                                builder: (context, snap) {
                                  final name = snap.data?.name ?? _tournament!.myLeaderId!;
                                  return TextFormField(
                                    initialValue: name,
                                    enabled: false,
                                    decoration: const InputDecoration(
                                      labelText: 'My Leader (fixed in this tournament)',
                                    ),
                                  );
                                },
                              )
                            else
                              _LeaderAutocompleteField(
                                label: 'My Leader',
                                leaders: _leaders,
                                validatorMsg: 'Choose your leader',
                                onSavedId: (id) => _myLeaderId = id,
                                showInitialList: true,
                              ),

                            const SizedBox(height: 16),
                            _LeaderAutocompleteField(
                              label: 'Opponent Leader',
                              leaders: _leaders,
                              validatorMsg: 'Choose the opponent leader',
                              onSavedId: (id) => _oppLeaderId = id,
                              showInitialList: true,
                            ),

                            const SizedBox(height: 16),
                            SwitchListTile(
                              contentPadding: EdgeInsets.zero,
                              title: const Text('Won the coin flip'),
                              value: _wonCoin,
                              onChanged: (v) => setState(() => _wonCoin = v),
                            ),
                            const SizedBox(height: 8),

                            DropdownButtonFormField<Start>(
                              value: _start,
                              decoration: const InputDecoration(labelText: 'Starting turn'),
                              items: const [
                                DropdownMenuItem(value: Start.first, child: Text('First')),
                                DropdownMenuItem(value: Start.second, child: Text('Second')),
                              ],
                              onChanged: (v) => setState(() => _start = v ?? Start.first),
                            ),
                            const SizedBox(height: 16),

                            DropdownButtonFormField<Outcome>(
                              value: _outcome,
                              decoration: const InputDecoration(labelText: 'Result'),
                              items: Outcome.values
                                  .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
                                  .toList(),
                              onChanged: (v) => setState(() => _outcome = v ?? Outcome.win),
                            ),
                            const SizedBox(height: 16),

                            TextFormField(
                              decoration: const InputDecoration(labelText: 'Notes (optional)'),
                              maxLines: 3,
                              onSaved: (v) => _notes = (v?.trim().isEmpty ?? true) ? null : v!.trim(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () async {
                      final ok = _formKey.currentState?.validate() ?? false;
                      if (!ok) return;
                      _formKey.currentState!.save();

                      final myLeaderForThisRound = _tournament?.myLeaderId ?? _myLeaderId;
                      if (myLeaderForThisRound == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Choose your leader.')),
                        );
                        return;
                      }

                      final isar = await IsarDb.open();
                      final repo = RoundRepo(isar);
                      final r = RoundEntry()
                        ..tournamentId = widget.tournamentId
                        ..roundNumber = int.parse(_roundCtrl.text)
                        ..myLeaderId = myLeaderForThisRound
                        ..oppLeaderId = _oppLeaderId!
                        ..wonCoinFlip = _wonCoin
                        ..start = _start
                        ..outcome = _outcome
                        ..notes = _notes;
                      await repo.upsert(r);

                      if (_tournament?.myLeaderId == null) {
                        final tRepo = TournamentRepo(isar);
                        await tRepo.setMyLeader(widget.tournamentId, myLeaderForThisRound);
                      }

                      if (!mounted) return;
                      if (Navigator.canPop(context)) {
                        context.pop();
                      } else {
                        context.go('/tournament/${widget.tournamentId}');
                      }
                    },
                    child: const Text('Save round'),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
    );
  }
}

class _LeaderAutocompleteField extends StatefulWidget {
  final String label;
  final List<Leader> leaders;
  final void Function(String id) onSavedId;
  final String validatorMsg;
  final bool showInitialList;

  const _LeaderAutocompleteField({
    required this.label,
    required this.leaders,
    required this.onSavedId,
    required this.validatorMsg,
    this.showInitialList = false,
  });

  @override
  State<_LeaderAutocompleteField> createState() => _LeaderAutocompleteFieldState();
}

class _LeaderAutocompleteFieldState extends State<_LeaderAutocompleteField> {
  Leader? _selected;

  Iterable<Leader> _filter(String q) {
    final s = q.trim().toLowerCase();
    if (s.isEmpty) return widget.leaders.take(30);
    return widget.leaders.where((l) {
      final name = l.name.toLowerCase();
      final code = l.id.split('_').first.toLowerCase();
      return name.contains(s) || code.contains(s);
    }).take(50);
  }

  @override
  Widget build(BuildContext context) {
    return Autocomplete<Leader>(
      displayStringForOption: (l) => l.name,
      optionsBuilder: (t) => _filter(t.text),
      fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
        return TextFormField(
          controller: controller,
          focusNode: focusNode,
          decoration: InputDecoration(labelText: widget.label, hintText: 'Type a name or code'),
          validator: (_) => _selected == null ? widget.validatorMsg : null,
          onSaved: (_) => widget.onSavedId(_selected!.id),
          onChanged: (_) => setState(() {}),
        );
      },
      onSelected: (l) => _selected = l,
      optionsViewBuilder: (context, onSelected, options) => Align(
        alignment: Alignment.topLeft,
        child: Material(
          elevation: 4,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 320, minWidth: 280),
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: options.length,
              itemBuilder: (context, i) {
                final l = options.elementAt(i);
                final code = l.id.split('_').first;
                return ListTile(
                  dense: true,
                  title: Text(l.name),
                  subtitle: Text(code),
                  onTap: () => onSelected(l),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
