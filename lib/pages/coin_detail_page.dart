import 'dart:math' as math;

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

  List<FlSpot> _chartSpots() {
    final values = coin.sparkline.where((value) => value.isFinite).toList();
    if (values.length < 2) return const [FlSpot(0, 0.5), FlSpot(1, 0.5)];

    final first = values.first == 0 ? 1 : values.first;
    final movement = values.map((value) => (value - first) / first).toList();
    final minValue = movement.reduce((a, b) => math.min(a, b).toDouble());
    final maxValue = movement.reduce((a, b) => math.max(a, b).toDouble());
    final range = maxValue - minValue;
    final step = math.max(1, (movement.length / 80).ceil());
    final sampled = <double>[];
    for (var i = 0; i < movement.length; i += step) {
      sampled.add(movement[i]);
    }
    if (sampled.last != movement.last) sampled.add(movement.last);

    return [
      for (var i = 0; i < sampled.length; i++)
        FlSpot(
          i.toDouble(),
          range == 0 ? 0.5 : 0.12 + ((sampled[i] - minValue) / range) * 0.76,
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final up = coin.change >= 0;
    final c = Get.find<CryptoController>();
    final chartSpots = _chartSpots();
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      coin.name,
                      softWrap: true,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(coin.symbol, style: const TextStyle(color: muted)),
                  ],
                ),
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
                maxY: 1,
                minX: 0,
                maxX: math.max(1, chartSpots.length - 1).toDouble(),
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineTouchData: const LineTouchData(enabled: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: chartSpots,
                    color: up ? positive : negative,
                    isCurved: true,
                    curveSmoothness: 0.25,
                    barWidth: 2.5,
                    preventCurveOverShooting: true,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: (up ? positive : negative).withValues(alpha: 0.08),
                    ),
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
