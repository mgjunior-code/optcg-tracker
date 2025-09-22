/// Gera a URL oficial da imagem da carta a partir do "leaderId"
/// usado no app (ex.: "OP12-001_Silvers_Rayleigh").
///
/// Ex.: "OP12-001_Silvers_Rayleigh"
///   -> https://en.onepiece-cardgame.com/images/cardlist/card/OP12-001.png
String leaderImageUrlFromId(String leaderId) {
  // pega só o código no começo (OPxx-yyy, STxx-yyy, etc.)
  final code = leaderId.split('_').first.trim();
  return 'https://en.onepiece-cardgame.com/images/cardlist/card/$code.png';
}
