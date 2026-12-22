import '../data/app_data.dart';
import '../data/models/sticker.dart';

typedef Edit = Shop Function(Shop);

class Shop {
  final Map<int, int> basket;
  final Set<int> saved;
  final StickerType filter;
  final bool night;

  const Shop._(this.basket, this.saved, this.filter, this.night);
  const Shop.empty() : this._(const {}, const {}, StickerType.all, false);

  Iterable<Sticker> get items => catalog.where(
      (s) => filter == StickerType.all || s.type == filter);
  int get pieces => basket.values.fold(0, (sum, q) => sum + q);
  int get amount => basket.entries.fold(
      0, (sum, row) => sum + products[row.key]!.price * row.value);
  int get fee => basket.isEmpty ? 0 : 5;
  int get total => amount + fee;

  Shop select(StickerType type) => Shop._(basket, saved, type, night);
  Shop switchTheme() => Shop._(basket, saved, filter, !night);

  Shop favorite(int id) {
    final next = Set.of(saved);
    if (!next.add(id)) next.remove(id);
    return Shop._(basket, Set.unmodifiable(next), filter, night);
  }

  Shop put(int id, int count) {
    if (count < 1 || !products.containsKey(id)) return this;
    final next = {...basket, id: count};
    return Shop._(Map.unmodifiable(next), saved, filter, night);
  }

  Shop remove(int id) {
    final next = Map.of(basket)..remove(id);
    return Shop._(Map.unmodifiable(next), saved, filter, night);
  }

  Shop finish() => Shop._(const {}, saved, filter, night);
}
