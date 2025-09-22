import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:isar/isar.dart';
import '../../../data/isar_init.dart';
import '../../../models/tournament.dart';
import '../../../repos/tournament_repo.dart';

class TournamentFormPage extends StatefulWidget {
  const TournamentFormPage({super.key});

  @override
  State<TournamentFormPage> createState() => _TournamentFormPageState();
}

class _TournamentFormPageState extends State<TournamentFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _locationCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 3),
      lastDate: DateTime(now.year + 3),
      initialDate: _date,
    );
    if (picked != null) {
      setState(() => _date = DateTime(picked.year, picked.month, picked.day));
    }
  }

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('dd/MM/yyyy');

    return Scaffold(
      appBar: AppBar(
        title: const Text('New tournament'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body: ListView(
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
                      controller: _nameCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Store/Tournament name',
                        hintText: 'e.g., Fortaleza Jogos',
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Enter the store/tournament name'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            enabled: false,
                            decoration: InputDecoration(
                              labelText: 'Date',
                              hintText: fmt.format(_date),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        FilledButton.icon(
                          onPressed: _pickDate,
                          icon: const Icon(Icons.event),
                          label: Text(fmt.format(_date)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _locationCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Location (optional)',
                        hintText: 'Address, district…',
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _notesCtrl,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Notes (optional)',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () async {
              final ok = _formKey.currentState?.validate() ?? false;
              if (!ok) return;

              final isar = await IsarDb.open();
              final repo = TournamentRepo(isar);
              final t = Tournament()
                ..name = _nameCtrl.text.trim()
                ..date = _date
                ..location = _locationCtrl.text.trim().isEmpty ? null : _locationCtrl.text.trim()
                ..notes = _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim();

              final id = await repo.upsert(t);

              if (!mounted) return;
              // go straight to "Add Round" for the created tournament
              context.go('/tournament/$id/add-round');
            },
            icon: const Icon(Icons.save),
            label: const Text('Save & add rounds'),
          ),
        ],
      ),
    );
  }
}
