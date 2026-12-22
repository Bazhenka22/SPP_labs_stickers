import 'package:flutter/material.dart';

import '../../data/app_data.dart';
import '../../data/models/sticker.dart';
import '../../states/sticker_state.dart';
import '../widgets/counter_button.dart';
import 'sticker_list_screen.dart';

class Details extends StatefulWidget {
  final int id;
  final Shop shop;
  final ValueChanged<Edit> edit;
  final VoidCallback close;
  const Details(this.id, this.shop, this.edit, this.close, {super.key});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  late int count = widget.shop.basket[widget.id] ?? 1;

  @override
  Widget build(BuildContext context) {
    final id = widget.id;
    final item = products[id]!;
    final saved = widget.shop.saved.contains(id);
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: widget.close),
        title: Text(item.name),
        actions: [
          IconButton(
            tooltip: saved ? 'Убрать из избранного' : 'В избранное',
            onPressed: () => widget.edit((s) => s.favorite(id)),
            icon: Icon(saved ? Icons.favorite : Icons.favorite_border),
          ),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Image.asset(item.image, height: 210),
        const SizedBox(height: 16),
        Text(labels[item.type.index], textAlign: TextAlign.center),
        Text('Рейтинг ${item.score} из 5 · ${item.votes} оценок',
            textAlign: TextAlign.center),
        const Divider(height: 36),
        Text('Цена за штуку — ${dollars(item.price)}'),
        Center(child: StepperRow(count, (q) => setState(() => count = q))),
        FilledButton(
          onPressed: () {
            final quantity = count;
            widget.edit((s) => s.put(id, quantity));
            widget.close();
          },
          child: Text('В корзину · ${dollars(item.price * count)}'),
        ),
      ]),
    );
  }
}
