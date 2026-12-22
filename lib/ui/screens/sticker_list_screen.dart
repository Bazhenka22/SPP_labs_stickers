import 'package:flutter/material.dart';

import '../../data/models/sticker.dart';
import '../../states/sticker_state.dart';

const labels = ['Все', 'Игрушки', 'Животные', 'Растения',
    'Ягоды', 'Фрукты', 'Другое'];

class CatalogPage extends StatelessWidget {
  final Shop shop;
  final ValueChanged<Edit> edit;
  final ValueChanged<int> open;
  const CatalogPage(this.shop, this.edit, this.open, {super.key});

  @override
  Widget build(BuildContext context) {
    final list = shop.items.toList();
    return Column(children: [
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(children: [
          for (final type in StickerType.values)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                selected: type == shop.filter,
                label: Text(labels[type.index]),
                onSelected: (_) => edit((s) => s.select(type)),
              ),
            ),
        ]),
      ),
      Expanded(
        child: GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 240, mainAxisExtent: 196,
            crossAxisSpacing: 8, mainAxisSpacing: 8,
          ),
          itemCount: list.length,
          itemBuilder: (context, index) {
            final item = list[index];
            return Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => open(item.id),
                child: Column(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(item.image, height: 108),
                    Text(item.name, style: Theme.of(context).textTheme.titleMedium),
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Text(dollars(item.price)),
                      if (shop.saved.contains(item.id))
                        const Icon(Icons.favorite, size: 18, color: Colors.red),
                    ]),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    ]);
  }
}
