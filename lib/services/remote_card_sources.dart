import 'dart:convert';
import 'package:http/http.dart' as http;
import 'leader_catalog.dart';

/// Fonte aberta de cards: https://optcg-api.ryanmichaelhirst.us/
/// Docs: /docs/cards/list — aceita filtros como `type`, `color`, `search`, etc.
class ApiTcgClient {
  /// Garante que o cache existe e não está vazio.
  static Future<void> ensureLeadersCachePopulated() async {
    if (!(await LeaderCatalog.cacheExists())) {
      final n = await refreshLeadersToCache();
      if (n > 0) return;
    }
    final current = await LeaderCatalog.reloadFromDisk();
    if (current.isEmpty) {
      final n = await refreshLeadersToCache();
      if (n > 0) return;
      // último fallback: deixa vazio; a UI usa o asset embutido
    }
  }

  /// Atualiza o cache com todos os líderes disponíveis.
  /// Retorna a contagem persistida.
  static Future<int> refreshLeadersToCache() async {
    try {
      final leaders = await _fetchLeadersFromRyanApi();
      if (leaders.isNotEmpty) {
        await LeaderCatalog.saveAll(leaders);
        return leaders.length;
      }
    } catch (_) {
      // mantém tentativa de outras fontes no futuro
    }
    return 0;
  }

  /// -------- Ryan API (sem auth) --------
  /// GET /api/v1/cards?type=Leader&per_page=200&page=N
  static Future<List<Leader>> _fetchLeadersFromRyanApi() async {
    const base = 'https://optcg-api.ryanmichaelhirst.us/api/v1/cards';
    const perPage = 200;
    int page = 1;
    int totalPages = 1;

    final out = <Leader>[];

    // Tentativas de filtro válidas (algumas instalações aceitam variações)
    final queryCombos = <Map<String, String>>[
      {'type': 'Leader'},   // ✅ principal
      {'type': 'LEADER'},   // fallback
      {'class': 'Leader'},  // fallback (se o servidor aceitar)
    ];

    for (final combo in queryCombos) {
      // reseta paginação para cada combo
      page = 1;
      totalPages = 1;
      out.clear();

      do {
        final qp = {
          ...combo,
          'per_page': '$perPage',
          'page': '$page',
        };

        final uri = Uri.parse(base).replace(queryParameters: qp);
        final res = await http.get(uri);
        if (res.statusCode != 200) {
          throw Exception('Ryan API HTTP ${res.statusCode}');
        }

        final body = jsonDecode(res.body);
        if (body is! Map<String, dynamic>) break;

        final data = (body['data'] as List?) ?? const [];
        if (data.isEmpty && page == 1) {
          // este combo não retornou nada — tenta o próximo combo
          break;
        }

        totalPages = (body['total_pages'] as num?)?.toInt() ?? page;

        for (final e in data) {
          final m = e as Map<String, dynamic>;
          final code = (m['code'] ?? m['id'] ?? '').toString();
          final name = (m['name'] ?? '').toString();

          // Normaliza cor: "red" -> "Red"
          final colorRaw = (m['color'] ?? '').toString();
          final colors = colorRaw.isEmpty
              ? const <String>[]
              : colorRaw
                  .split(RegExp(r'[/,]'))
                  .map((s) => s.trim())
                  .where((s) => s.isNotEmpty)
                  .map(_titleCase)
                  .toList();

          // URL da imagem: preferir a da API; fallback = site oficial
          final img = (m['image'] as String?) ??
              'https://en.onepiece-cardgame.com/images/cardlist/card/$code.png';

          out.add(Leader(
            id: '${code}_${_slug(name)}',
            name: name,
            colors: colors,
            image: img,
          ));
        }

        page++;
      } while (page <= totalPages);

      if (out.isNotEmpty) break; // já conseguimos com este combo
    }

    // dedup por id
    final map = <String, Leader>{for (final l in out) l.id: l};
    return map.values.toList();
  }

  static String _slug(String s) => s
      .replaceAll(RegExp(r'[^a-zA-Z0-9]+'), '_')
      .replaceAll(RegExp('_+'), '_')
      .replaceAll(RegExp('^_|_\$'), '');

  static String _titleCase(String s) {
    if (s.isEmpty) return s;
    return s[0].toUpperCase() + s.substring(1).toLowerCase();
  }
}
