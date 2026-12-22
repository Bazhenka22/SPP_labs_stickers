import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'sticker_state.dart';

typedef ShopView = Widget Function(Shop shop, ValueChanged<Edit> edit);

class MarketNotifier extends StateNotifier<Shop> {
  MarketNotifier() : super(const Shop.empty());

  void edit(Edit change) => state = change(state);
}

final market = StateNotifierProvider<MarketNotifier, Shop>(
  (ref) => MarketNotifier(),
);

class ShopController extends StatelessWidget {
  final ShopView builder;
  const ShopController({super.key, required this.builder});

  @override
  Widget build(BuildContext context) => ProviderScope(
        child: Consumer(
          builder: (_, ref, child) => builder(
            ref.watch(market), ref.read(market.notifier).edit,
          ),
        ),
      );
}
