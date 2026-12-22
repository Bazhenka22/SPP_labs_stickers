import 'package:flutter/material.dart';

import 'states/controller.dart';
import 'ui/screens/home_screen.dart';

void main() => runApp(const StickerApp());

class StickerApp extends StatelessWidget {
  const StickerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ShopController(builder: (shop, edit) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'SunStickers',
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        darkTheme: ThemeData(
          colorSchemeSeed: Colors.teal,
          brightness: Brightness.dark,
        ),
        themeMode: shop.night ? ThemeMode.dark : ThemeMode.light,
        home: HomeScreen(shop, edit),
      );
    });
  }
}
