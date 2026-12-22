enum StickerType { all, toy, fauna, plant, berry, fruit, other }

class Sticker {
  final int id;
  final String name;
  final String image;
  final StickerType type;
  final int price;
  final double score;
  final int votes;

  const Sticker(this.id, this.name, this.image, this.type, this.price,
      this.score, this.votes);
}

String dollars(int amount) => '\$$amount.00';
