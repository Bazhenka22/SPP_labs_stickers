import 'package:flutter/material.dart';

import '../../data/app_data.dart';
import '../../data/models/sticker.dart';
import '../../states/sticker_state.dart';
import '../../ui_kit/app_assets.dart';
import '../widgets/counter_button.dart';

class BasketPage extends StatelessWidget {
  final Shop shop;
  final ValueChanged<Edit> edit;
  final ValueChanged<int> open;
  const BasketPage(this.shop, this.edit, this.open, {super.key});

  Widget line(String text, int value) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [Text(text), Text(dollars(value))],
  );

  @override
  Widget build(BuildContext context) {
    if (shop.basket.isEmpty) {
      return Center(child: ListView(shrinkWrap: true, children: [
        Image.asset(AppAsset.emptyCart, height: 140),
        const Text('Корзина пуста', textAlign: TextAlign.center),
      ]));
    }
    return ListView(padding: const EdgeInsets.all(16), children: [
      for (final row in shop.basket.entries) position(row.key, row.value),
      const Divider(),
      line('Товары (${shop.pieces} шт.)', shop.amount),
      line('Сбор', shop.fee),
      line('Итого', shop.total),
      const SizedBox(height: 14),
      FilledButton(
        onPressed: () => edit((s) => s.finish()),
        child: const Text('Оформить заказ'),
      ),
    ]);
  }

  Widget position(int id, int count) {
    final item = products[id]!;
    return Card(child: Column(children: [
      ListTile(
        leading: Image.asset(item.image, width: 48),
        title: Text(item.name),
        onTap: () => open(id),
        trailing: IconButton(
          tooltip: 'Удалить',
          onPressed: () => edit((s) => s.remove(id)),
          icon: const Icon(Icons.delete_outline),
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          StepperRow(count, (q) => edit((s) => s.put(id, q))),
          Text(dollars(count * item.price)),
        ]),
      ),
    ]));
  }
}
