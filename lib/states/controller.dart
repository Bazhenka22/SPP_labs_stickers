import 'package:flutter/material.dart';

import 'sticker_state.dart';

typedef ShopView = Widget Function(Shop shop, ValueChanged<Edit> edit);

class ShopController extends StatefulWidget {
  final ShopView builder;
  const ShopController({super.key, required this.builder});

  @override
  State<ShopController> createState() => _ShopControllerState();
}

class _ShopControllerState extends State<ShopController> {
  Shop shop = const Shop.empty();

  void edit(Edit change) {
    setState(() => shop = change(shop));
  }

  @override
  Widget build(BuildContext context) => widget.builder(shop, edit);
}
