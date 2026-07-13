import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/homestay.dart';

class FavoriteProvider extends ChangeNotifier {
  List<Homestay> get favorites =>
      mockHomestays.where((item) => item.isFavorite).toList();

  void toggleFavorite(Homestay homestay) {
    homestay.isFavorite = !homestay.isFavorite;
    notifyListeners();
  }

  bool isFavorite(Homestay homestay) => homestay.isFavorite;
}