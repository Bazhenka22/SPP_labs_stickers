import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'sticker_state.dart';

typedef ShopView = Widget Function(Shop shop, ValueChanged<Edit> edit);

class MarketController extends GetxController {
  final data = const Shop.empty().obs;

  void edit(Edit change) => data.value = change(data.value);
}

class ShopController extends StatelessWidget {
  final ShopView builder;
  const ShopController({super.key, required this.builder});

  @override
  Widget build(BuildContext context) => GetX<MarketController>(
        init: MarketController(),
        builder: (c) => builder(c.data.value, c.edit),
      );
}
