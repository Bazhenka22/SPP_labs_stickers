import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'sticker_state.dart';

typedef ShopView = Widget Function(Shop shop, ValueChanged<Edit> edit);

class MarketCubit extends Cubit<Shop> {
  MarketCubit() : super(const Shop.empty());

  void edit(Edit change) {
    final updated = change(state);
    if (updated != state) emit(updated);
  }
}

class ShopController extends StatelessWidget {
  final ShopView builder;
  const ShopController({super.key, required this.builder});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => MarketCubit(),
        child: BlocBuilder<MarketCubit, Shop>(
          builder: (ctx, shop) => builder(shop, ctx.read<MarketCubit>().edit),
        ),
      );
}
