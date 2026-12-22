import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';
import 'sticker_state.dart';

typedef ShopView = Widget Function(Shop shop, ValueChanged<Edit> edit);

class BasketAction {
  final Edit transform;
  BasketAction(this.transform);
}

Shop reducer(Shop previous, dynamic action) {
  if (action is BasketAction) return action.transform(previous);
  return previous;
}

class ShopController extends StatefulWidget {
  final ShopView builder;
  const ShopController({super.key, required this.builder});

  @override
  State<ShopController> createState() => _ShopControllerState();
}

class _ShopControllerState extends State<ShopController> {
  final store = Store<Shop>(reducer, initialState: const Shop.empty());

  @override
  void dispose() {
    store.teardown();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => StoreProvider<Shop>(
        store: store,
        child: StoreConnector<Shop, Shop>(
          converter: (source) => source.state,
          builder: (_, shop) => widget.builder(
            shop, (change) => store.dispatch(BasketAction(change)),
          ),
        ),
      );
}
