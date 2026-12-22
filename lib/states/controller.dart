import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'sticker_state.dart';

typedef ShopView = Widget Function(Shop shop, ValueChanged<Edit> edit);

class MarketModel extends ChangeNotifier {
  Shop _shop = const Shop.empty();
  Shop get shop => _shop;

  void edit(Edit change) {
    final next = change(_shop);
    if (next == _shop) return;
    _shop = next;
    notifyListeners();
  }
}

class ShopController extends StatelessWidget {
  final ShopView builder;
  const ShopController({super.key, required this.builder});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (_) => MarketModel(),
        child: Consumer<MarketModel>(
          builder: (_, model, child) => builder(model.shop, model.edit),
        ),
      );
}
