import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'sticker_state.dart';

typedef ShopView = Widget Function(Shop shop, ValueChanged<Edit> edit);

class OrderEvent {
  final Edit change;
  OrderEvent(this.change);
}

class MarketBloc extends Bloc<OrderEvent, Shop> {
  MarketBloc() : super(const Shop.empty()) {
    on<OrderEvent>((event, emit) => emit(event.change(state)));
  }
}

class ShopController extends StatelessWidget {
  final ShopView builder;
  const ShopController({super.key, required this.builder});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => MarketBloc(),
        child: BlocBuilder<MarketBloc, Shop>(
          builder: (ctx, shop) => builder(
            shop, (change) => ctx.read<MarketBloc>().add(OrderEvent(change)),
          ),
        ),
      );
}
