import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sun_stickers/data/app_data.dart';
import 'package:sun_stickers/data/models/sticker.dart';
import 'package:sun_stickers/main.dart';
import 'package:sun_stickers/states/sticker_state.dart';

void main() {
  const start = Shop.empty();

  test('Фильтр не влияет на состав заказа', () {
    expect(products.length, 22);
    final fruit = start.put(2, 2).select(StickerType.fruit);
    expect(fruit.items.map((item) => item.name), ['Apple', 'Pear']);
    expect(fruit.total, 35);
    expect(fruit.select(StickerType.all).items.length, 22);
  });

  test('Количество заменяется по ключу, сбор берётся один раз', () {
    final a = start.put(3, 1).put(3, 2).put(2, 1);
    expect(a.pieces, 3);
    expect(a.amount, 55);
    expect(a.total, 60);
    expect(a.put(2, 0).total, 60);
    expect(a.remove(3).total, 20);
    expect(start.basket, isEmpty);
  });

  test('Оформление сохраняет избранное и тему', () {
    final a = start.favorite(3).switchTheme().put(3, 2).finish();
    expect(a.saved, {3});
    expect(a.night, isTrue);
    expect(a.total, 0);
    expect(a.favorite(3).saved, isEmpty);
  });

  testWidgets('Путь от каталога до оформления заказа', (tester) async {
    tester.view.physicalSize = const Size(440, 920);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const StickerApp());
    await tester.pumpAndSettle();

    Future<void> tap(Finder target) async {
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tap(find.text('Игрушки'));
    expect(find.text('Apple'), findsNothing);
    await tap(find.text('Balloon'));
    await tap(find.byTooltip('В избранное'));
    await tap(find.byIcon(Icons.add));
    await tap(find.text(r'В корзину · $40.00'));
    await tap(find.text('Корзина'));
    expect(find.text(r'$45.00'), findsOneWidget);
    await tap(find.text('Balloon'));
    await tap(find.byIcon(Icons.remove));
    await tap(find.byType(BackButton));
    expect(find.text(r'$45.00'), findsOneWidget);
    await tap(find.byIcon(Icons.remove));
    expect(find.text(r'$25.00'), findsOneWidget);
    await tap(find.byTooltip('Удалить'));
    expect(find.text('Корзина пуста'), findsOneWidget);
    await tap(find.text('Избранное'));
    await tap(find.text('Balloon'));
    await tap(find.text(r'В корзину · $20.00'));
    await tap(find.text('Корзина'));
    await tap(find.text('Оформить заказ'));
    expect(find.text('Корзина пуста'), findsOneWidget);
    await tap(find.text('Избранное'));
    await tap(find.byTooltip('Убрать из избранного'));
    expect(find.text('Нет избранных стикеров'), findsOneWidget);
    await tap(find.byTooltip('Сменить тему'));
    expect(tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
        ThemeMode.dark);
  });
}
