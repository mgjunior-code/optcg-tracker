import 'package:isar/isar.dart';
import '../models/deck.dart';

class DeckRepo {
  DeckRepo(this.isar);
  final Isar isar;

  Future<int> upsert(Deck deck) async {
    return await isar.writeTxn(() => isar.decks.put(deck));
  }

  Future<List<Deck>> all() => isar.decks.where().sortByName().findAll();

  Stream<List<Deck>> watchAll() =>
      isar.decks.where().sortByName().watch(fireImmediately: true);

  Future<Deck?> get(int id) => isar.decks.get(id);

  Future<void> delete(int id) async {
    await isar.writeTxn(() => isar.decks.delete(id));
  }
}
