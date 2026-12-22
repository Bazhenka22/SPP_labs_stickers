import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:mobx/mobx.dart';
import 'sticker_state.dart';

typedef ShopView = Widget Function(Shop shop, ValueChanged<Edit> edit);

class ShopController extends StatefulWidget {
  final ShopView builder;
  const ShopController({super.key, required this.builder});

  @override
  State<ShopController> createState() => _ShopControllerState();
}

class _ShopControllerState extends State<ShopController> {
  final data = Observable<Shop>(const Shop.empty());

  void edit(Edit change) {
    runInAction(() => data.value = change(data.value));
  }

  @override
  Widget build(BuildContext context) => Observer(
        builder: (_) => widget.builder(data.value, edit),
      );
}
