import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../app/theme.dart';
import '../controllers/crypto_controller.dart';
import '../widgets/coin_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<CryptoController>();
    return Obx(
      () => c.loading.value
          ? const Center(child: CircularProgressIndicator(color: gold))
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Header(),
                const SizedBox(height: 26),
                const Text(
                  'Market overview',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 14),
                const OverviewCard(),
                const SizedBox(height: 24),
                const Text(
                  'Top assets',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                if (c.usingDemoData.value)
                  const Text(
                    'Demo data — backend unavailable',
                    style: TextStyle(color: gold),
                  ),
                ...c.coins.take(5).map((coin) => CoinTile(coin: coin)),
              ],
            ),
    );
  }
}

class Header extends StatelessWidget {
  const Header({super.key});
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: gold,
          borderRadius: BorderRadius.circular(13),
        ),
        child: const Icon(Icons.bolt, color: background),
      ),
      const SizedBox(width: 12),
      const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'CryptoPulse',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
          ),
          Text(
            'Market intelligence',
            style: TextStyle(color: muted, fontSize: 12),
          ),
        ],
      ),
    ],
  );
}

class OverviewCard extends StatelessWidget {
  const OverviewCard({super.key});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: surface,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: border),
    ),
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Global market cap',
          style: TextStyle(
            color: muted,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
            height: 1.4,
          ),
        ),

        SizedBox(height: 7),
        Text(
          'CoinGecko market data via FastAPI',
          style: TextStyle(color: positive),
        ),
      ],
    ),
  );
}
