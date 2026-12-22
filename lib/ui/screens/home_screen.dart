import 'package:flutter/material.dart';

import '../../states/sticker_state.dart';
import 'cart_screen.dart';
import 'favorite_screen.dart';
import 'sticker_list_screen.dart';
import 'sticker_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final Shop shop;
  final ValueChanged<Edit> edit;
  const HomeScreen(this.shop, this.edit, {super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  int? selected;

  void open(int id) => setState(() => selected = id);
  void close() => setState(() => selected = null);

  @override
  Widget build(BuildContext context) {
    final shop = widget.shop;
    final edit = widget.edit;
    if (selected != null) {
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (popped, result) {
          if (!popped) close();
        },
        child: Details(selected!, shop, edit, close),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(['SunStickers', 'Избранное', 'Корзина'][tab]),
        actions: [
          IconButton(
            tooltip: 'Сменить тему',
            onPressed: () => edit((s) => s.switchTheme()),
            icon: Icon(shop.night ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: SafeArea(
        child: switch (tab) {
          0 => CatalogPage(shop, edit, open),
          1 => SavedPage(shop, edit, open),
          _ => BasketPage(shop, edit, open),
        },
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (index) => setState(() => tab = index),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.grid_view), label: 'Каталог'),
          const NavigationDestination(
            icon: Icon(Icons.favorite_outline), label: 'Избранное'),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: shop.pieces > 0,
              label: Text('${shop.pieces}'),
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            label: 'Корзина',
          ),
        ],
      ),
    );
  }
}
