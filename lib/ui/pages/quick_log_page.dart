import 'package:flutter/material.dart';
import '../../../data/isar_init.dart';
import '../../../models/match_log.dart';
import '../../../repos/match_repo.dart';

class QuickLogPage extends StatefulWidget {
  const QuickLogPage({super.key});

  @override
  State<QuickLogPage> createState() => _QuickLogPageState();
}

class _QuickLogPageState extends State<QuickLogPage> {
  final _formKey = GlobalKey<FormState>();
  String? _oppDeck;
  Outcome _outcome = Outcome.win;
  int? _myDeckId; // será setado no onSaved

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Log rápido')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Meu Deck ID (temporário)',
                  hintText: 'Ex.: 1',
                ),
                keyboardType: TextInputType.number,
                validator: (v) {
                  final s = v?.trim() ?? '';
                  if (s.isEmpty) return 'Informe o ID do seu deck';
                  final n = int.tryParse(s);
                  if (n == null) return 'Use apenas números';
                  if (n <= 0) return 'Use um número positivo';
                  return null;
                },
                onSaved: (v) {
                  _myDeckId = int.parse(v!.trim());
                },
              ),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Deck do oponente (opcional)',
                ),
                onSaved: (v) {
                  final s = v?.trim();
                  _oppDeck = (s == null || s.isEmpty) ? null : s;
                },
              ),
              DropdownButtonFormField<Outcome>(
                value: _outcome,
                decoration: const InputDecoration(labelText: 'Resultado'),
                items: Outcome.values
                    .map((o) => DropdownMenuItem(value: o, child: Text(o.name)))
                    .toList(),
                onChanged: (v) => setState(() => _outcome = v ?? Outcome.win),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () async {
                  // 1) valida
                  final ok = _formKey.currentState?.validate() ?? false;
                  if (!ok) return;

                  // 2) salva os campos (chama onSaved de cada TextFormField)
                  _formKey.currentState!.save();

                  try {
                    final isar = await IsarDb.open();
                    final repo = MatchRepo(isar);

                    final m = MatchLog()
                      ..date = DateTime.now()
                      ..myDeckId = _myDeckId! // agora garantido pelo validator + onSaved
                      ..opponentDeckName = _oppDeck
                      ..outcome = _outcome.index;

                    await repo.insert(m);

                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Partida registrada!')),
                    );
                    Navigator.of(context).pop();
                  } catch (e) {
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Erro ao salvar: $e')),
                    );
                  }
                },
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
