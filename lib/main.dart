import 'package:flutter/material.dart';
import 'app.dart';
import 'services/remote_card_sources.dart';
import 'services/leader_catalog.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Se ainda não existe cache, baixa da API.
    await ApiTcgClient.ensureLeadersCachePopulated();
    // Recarrega do disco para usar os líderes mais novos.
    await LeaderCatalog.reloadFromDisk();
  } catch (_) {
    // Ignora falhas silenciosamente (offline, etc.); UI usa asset como fallback.
  }

  runApp(const OptcgApp());
}
