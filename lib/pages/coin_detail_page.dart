import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:get/get.dart';
import '../app/theme.dart';
import '../controllers/crypto_controller.dart';
import '../models/coin.dart';
import '../widgets/coin_logo.dart';
import '../widgets/coin_tile.dart';

class CoinDetailPage extends StatelessWidget {
  final Coin coin;
  const CoinDetailPage({super.key, required this.coin});
  @override
  Widget build(BuildContext context) {
    final up = coin.change >= 0;
    final c = Get.find<CryptoController>();
    return Scaffold(
      appBar: AppBar(
        actions: [
          Obx(
            () => IconButton(
              onPressed: () => c.toggleWatchlist(coin),
              icon: Icon(
                c.watchlist.contains(coin.id) ? Icons.star : Icons.star_border,
                color: gold,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              CoinLogo(coin: coin),
              const SizedBox(width: 13),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coin.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(coin.symbol, style: const TextStyle(color: muted)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            formatMoney(coin.price),
            style: const TextStyle(fontSize: 35, fontWeight: FontWeight.w800),
          ),
          Text(
            '${up ? '+' : ''}${coin.change.toStringAsFixed(2)}% (24h)',
            style: TextStyle(color: up ? positive : negative),
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 250,
            child: LineChart(
              LineChartData(
                minY: 0,
                maxY: 11,
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: [
                      for (var i = 0; i < coin.sparkline.length; i++)
                        FlSpot(i.toDouble(), coin.sparkline[i]),
                    ],
                    color: up ? positive : negative,
                    isCurved: true,
                    dotData: const FlDotData(show: false),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 25),
          Text('Market cap: ${formatMoney(coin.marketCap)}'),
          const SizedBox(height: 8),
          Text('24h volume: ${formatMoney(coin.volume)}'),
        ],
      ),
    );
  }
}
