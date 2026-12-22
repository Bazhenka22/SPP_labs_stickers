import 'package:flutter/material.dart';

import '../../data/app_data.dart';
import '../../data/models/sticker.dart';
import '../../states/sticker_state.dart';
import '../../ui_kit/app_assets.dart';

class SavedPage extends StatelessWidget {
  final Shop shop;
  final ValueChanged<Edit> edit;
  final ValueChanged<int> open;
  const SavedPage(this.shop, this.edit, this.open, {super.key});

  @override
  Widget build(BuildContext context) {
    if (shop.saved.isEmpty) {
      return Center(child: ListView(shrinkWrap: true, children: [
        Image.asset(AppAsset.emptyFavorite, height: 140),
        const Text('Нет избранных стикеров', textAlign: TextAlign.center),
      ]));
    }
    return ListView(children: [
      for (final id in shop.saved)
        ListTile(
          leading: Image.asset(products[id]!.image, width: 48),
          title: Text(products[id]!.name),
          subtitle: Text(dollars(products[id]!.price)),
          onTap: () => open(id),
          trailing: IconButton(
            tooltip: 'Убрать из избранного',
            onPressed: () => edit((s) => s.favorite(id)),
            icon: const Icon(Icons.favorite, color: Colors.red),
          ),
        ),
    ]);
  }
}
