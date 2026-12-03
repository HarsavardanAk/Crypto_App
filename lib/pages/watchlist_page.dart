import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/crypto_controller.dart';
import '../widgets/coin_tile.dart';

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({super.key});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<CryptoController>();
    return Obx(
      () => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Watchlist',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
          ),
          Text('${c.watchlist.length} assets saved'),
          const SizedBox(height: 24),
          if (c.watchlist.isEmpty)
            const Center(child: Text('Your watchlist is empty'))
          else
            ...c.coins
                .where((coin) => c.watchlist.contains(coin.id))
                .map((coin) => CoinTile(coin: coin)),
        ],
      ),
    );
  }
}
