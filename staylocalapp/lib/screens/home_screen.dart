import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/mock_data.dart';
import '../models/homestay.dart';
import '../providers/theme_provider.dart';
import '../providers/favorite_provider.dart';
import '../widgets/homestay_card.dart';
import '../widgets/stay_local_header.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String query = '';
  double maxPrice = 500000;

  List<Homestay> get filteredHomestays {
    return mockHomestays.where((item) {
      final matchQuery =
          item.name.toLowerCase().contains(query.toLowerCase()) ||
          item.location.toLowerCase().contains(query.toLowerCase()) ||
          item.description.toLowerCase().contains(query.toLowerCase());
      final matchPrice = item.price <= maxPrice;
      return matchQuery && matchPrice;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeProvider>().isDarkMode;
    // Watch FavoriteProvider supaya HomeScreen rebuild saat status favorit berubah
    context.watch<FavoriteProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [const Color(0xFF0F172A), const Color(0xFF111827)]
                : [const Color(0xFFF5F8FF), const Color(0xFFEAF2FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              const StayLocalHeader(),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Hasil pencarian',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
              const SizedBox(height: 8),
              if (filteredHomestays.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Center(
                    child: Text(
                      'Tidak ada homestay yang cocok.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ),
              ...filteredHomestays.map(
                (item) => HomestayCard(
                  homestay: item,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(homestay: item),
                      ),
                    );
                  },
                  onFavorite: () {
                    context.read<FavoriteProvider>().toggleFavorite(item);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
