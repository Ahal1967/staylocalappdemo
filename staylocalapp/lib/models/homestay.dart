class Homestay {
  final String name;
  final String location;
  final String description;
  final String imageUrl;
  final int price;
  final double rating;
  bool isFavorite;

  Homestay({
    required this.name,
    required this.location,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.rating,
    this.isFavorite = false,
  });
}