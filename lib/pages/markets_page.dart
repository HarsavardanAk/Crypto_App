import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/crypto_controller.dart';
import '../widgets/coin_tile.dart';

class MarketsPage extends StatelessWidget {
  const MarketsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<CryptoController>();
    return Obx(
      () => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Markets',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const Text('Live assets from the CryptoPulse backend'),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            children: ['Market Cap', 'Price', '24h Change']
                .map(
                  (s) => ChoiceChip(
                    label: Text(s),
                    selected: c.sort.value == s,
                    onSelected: (_) => c.sort.value = s,
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 18),
          ...c.filtered.map((coin) => CoinTile(coin: coin)),
        ],
      ),
    );
  }
}
