import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../app/theme.dart';
import '../controllers/crypto_controller.dart';
import '../models/coin.dart';
import '../pages/coin_detail_page.dart';
import 'coin_logo.dart';
import 'mini_chart.dart';

String formatMoney(double value) => value >= 1000
    ? '\$${value.toStringAsFixed(0)}'
    : value < 2
    ? '\$${value.toStringAsFixed(3)}'
    : '\$${value.toStringAsFixed(2)}';

class CoinTile extends StatelessWidget {
  final Coin coin;
  const CoinTile({super.key, required this.coin});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<CryptoController>();
    final up = coin.change >= 0;
    return GestureDetector(
      onTap: () => Get.to(() => CoinDetailPage(coin: coin)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: border),
        ),
        child: Row(
          children: [
            CoinLogo(coin: coin),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coin.name,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    coin.symbol,
                    style: const TextStyle(color: muted, fontSize: 12),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 60,
              height: 32,
              child: MiniChart(values: coin.sparkline, isPositive: up),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatMoney(coin.price),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  '${up ? '+' : ''}${coin.change.toStringAsFixed(2)}%',
                  style: TextStyle(
                    color: up ? positive : negative,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            IconButton(
              onPressed: () => c.toggleWatchlist(coin),
              icon: Obx(
                () => Icon(
                  c.watchlist.contains(coin.id)
                      ? Icons.star
                      : Icons.star_border,
                  color: c.watchlist.contains(coin.id) ? gold : muted,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
