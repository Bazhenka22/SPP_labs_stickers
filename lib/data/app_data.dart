import '../ui_kit/app_assets.dart';
import 'models/sticker.dart';

const catalog = <Sticker>[
  Sticker(1, "Apple", AppAsset.apple, StickerType.fruit, 10, 5.0, 150),
  Sticker(2, "Ball", AppAsset.ball, StickerType.toy, 15, 3.5, 652),
  Sticker(3, "Balloon", AppAsset.balloon, StickerType.toy, 20, 4.0, 723),
  Sticker(4, "Bear", AppAsset.bear, StickerType.toy, 40, 2.5, 456),
  Sticker(5, "Strawberry", AppAsset.berry, StickerType.berry, 10, 4.5, 650),
  Sticker(6, "Dandelion", AppAsset.dandelion, StickerType.plant, 20, 1.5, 350),
  Sticker(7, "Dinosaur", AppAsset.dinosaur, StickerType.fauna, 12, 3.5, 265),
  Sticker(8, "Dolphin", AppAsset.dolphin, StickerType.fauna, 30, 4.0, 890),
  Sticker(9, "Elephant", AppAsset.elephant, StickerType.fauna, 10, 5.0, 900),
  Sticker(10, "Fir-tree", AppAsset.firtree, StickerType.plant, 15, 3.5, 420),
  Sticker(11, "Fish", AppAsset.fish, StickerType.fauna, 25, 3.0, 263),
  Sticker(12, "Flower", AppAsset.flower, StickerType.plant, 20, 5.0, 560),
  Sticker(13, "Home", AppAsset.home, StickerType.other, 15, 2.5, 361),
  Sticker(14, "Mushroom", AppAsset.mushroom, StickerType.other, 12, 4.5, 915),
  Sticker(15, "Pear", AppAsset.pear, StickerType.fruit, 10, 3.5, 210),
  Sticker(16, "Penguin", AppAsset.penguin, StickerType.fauna, 5, 4.0, 304),
  Sticker(17, "Raccoon", AppAsset.raccoon, StickerType.fauna, 15, 4.5, 356),
  Sticker(18, "Snail", AppAsset.snail, StickerType.fauna, 13, 3.0, 203),
  Sticker(19, "Star", AppAsset.star, StickerType.toy, 20, 1.0, 278),
  Sticker(20, "Train", AppAsset.train, StickerType.toy, 10, 1.5, 734),
  Sticker(21, "Umbrella", AppAsset.umbrella, StickerType.other, 20, 2.5, 671),
  Sticker(22, "Watermelon", AppAsset.watermelon, StickerType.berry, 18, 3.5, 567),
];

final products = {for (final item in catalog) item.id: item};
