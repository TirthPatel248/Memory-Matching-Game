/// Represents a single card in the memory matching game.
class CardModel {
  final int id;
  final String animalName;
  final String imagePath;
  bool isFaceUp;
  bool isMatched;

  CardModel({
    required this.id,
    required this.animalName,
    required this.imagePath,
    this.isFaceUp = false,
    this.isMatched = false,
  });
}
