// lib/services/leader_catalog.dart
import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';

class Leader {
  final String id;      // ex.: "OP01-003_Monkey_D_Luffy"
  final String name;    // ex.: "Monkey D. Luffy"
  final List<String> colors;
  final String image;   // URL (pode ficar vazio; a UI pode montar pela convenção)

  Leader({
    required this.id,
    required this.name,
    required this.colors,
    required this.image,
  });

  factory Leader.fromJson(Map<String, dynamic> j) => Leader(
        id: j['id'] as String,
        name: j['name'] as String,
        colors: (j['colors'] as List).cast<String>(),
        image: (j['image'] as String?) ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'colors': colors,
        'image': image,
      };
}

class LeaderCatalog {
  static List<Leader>? _cache;

  // Arquivo de cache gravável (app documents)
  static Future<File> _cacheFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/leaders_cache.json');
  }

  /// O cache em disco existe?
  static Future<bool> cacheExists() async {
    final f = await _cacheFile();
    return f.exists();
  }

  /// Limpa cache em memória (força recarga no próximo load/reload).
  static Future<void> clearMemoryCache() async {
    _cache = null;
  }

  /// Recarrega do disco (ou asset, se não houver cache). Zera memória antes.
  static Future<List<Leader>> reloadFromDisk() async {
    _cache = null;
    return load();
  }

  /// Carrega catálogo:
  /// 1) se já estiver em memória, retorna
  /// 2) tenta ler o cache em disco (leaders_cache.json)
  /// 3) fallback: lê o asset empacotado (assets/data/leaders.json)
  static Future<List<Leader>> load() async {
    if (_cache != null) return _cache!;

    // 2) cache em disco
    final file = await _cacheFile();
    if (await file.exists()) {
      final raw = await file.readAsString();
      final list =
          (jsonDecode(raw) as List).map((e) => Leader.fromJson(e)).toList();
      _cache = list;
      return _cache!;
    }

    // 3) fallback no asset empacotado
    final raw = await rootBundle.loadString('assets/data/leaders.json');
    final list =
        (jsonDecode(raw) as List).map((e) => Leader.fromJson(e)).toList();
    _cache = list;
    return _cache!;
  }

  /// Salva (substitui) o catálogo no cache gravável e atualiza a memória.
  static Future<void> saveAll(List<Leader> leaders) async {
    final file = await _cacheFile();
    await file.create(recursive: true);
    await file.writeAsString(
      const JsonEncoder.withIndent('  ')
          .convert(leaders.map((e) => e.toJson()).toList()),
    );
    _cache = leaders;
  }

  /// Busca por ID exato. Retorna null se não achar.
  static Future<Leader?> findById(String id) async {
    final all = await load();
    for (final e in all) {
      if (e.id == id) return e;
    }
    return null;
  }

  /// Busca por ID ou nome (case-insensitive). Retorna null se não achar.
  static Future<Leader?> byIdOrName(String q) async {
    final s = q.trim().toLowerCase();
    final all = await load();
    for (final e in all) {
      if (e.id.toLowerCase() == s || e.name.toLowerCase() == s) {
        return e;
      }
    }
    return null;
  }

  /// Busca por substring no nome (case-insensitive).
  static Future<List<Leader>> searchByName(String q) async {
    final s = q.trim().toLowerCase();
    final all = await load();
    return all.where((e) => e.name.toLowerCase().contains(s)).toList();
  }

    /// Remove o arquivo leaders_cache.json do disco e zera o cache em memória.
  static Future<void> deleteDiskCache() async {
    final f = await _cacheFile();
    if (await f.exists()) {
      await f.delete();
    }
    _cache = null;
  }

}
