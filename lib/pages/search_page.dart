import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../app/theme.dart';
import '../controllers/crypto_controller.dart';
import '../widgets/coin_tile.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<CryptoController>();
    return Obx(
      () => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Search assets',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: c.searchController,
            onChanged: c.searchChanged,
            decoration: InputDecoration(
              hintText: 'Search name',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          ...c.filtered.map((coin) => CoinTile(coin: coin)),
        ],
      ),
    );
  }
}
