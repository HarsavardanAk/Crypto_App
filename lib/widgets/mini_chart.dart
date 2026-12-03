import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../app/theme.dart';

class MiniChart extends StatelessWidget {
  final List<double> values;
  final bool isPositive;

  const MiniChart({super.key, required this.values, required this.isPositive});

  List<FlSpot> _spots() {
    final clean = values.where((value) => value.isFinite).toList();
    if (clean.length < 2) return const [FlSpot(0, 0.5), FlSpot(1, 0.5)];

    // Use relative movement instead of absolute price, so every coin stays
    // legible regardless of whether it costs $1 or $60,000.
    final first = clean.first == 0 ? 1 : clean.first;
    final movement = clean.map((value) => (value - first) / first).toList();
    final minValue = movement.reduce(math.min);
    final maxValue = movement.reduce(math.max);
    final range = maxValue - minValue;

    // Downsample long seven-day sparklines for a smooth compact chart.
    final step = math.max(1, (movement.length / 28).ceil());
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
    final color = isPositive ? positive : negative;
    final spots = _spots();
    return LineChart(
      LineChartData(
        minY: 0,
        maxY: 1,
        minX: 0,
        maxX: math.max(1, spots.length - 1).toDouble(),
        clipData: const FlClipData.all(),
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineTouchData: const LineTouchData(enabled: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            color: color,
            isCurved: true,
            curveSmoothness: 0.25,
            barWidth: 2,
            preventCurveOverShooting: true,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: color.withValues(alpha: 0.08),
            ),
          ),
        ],
      ),
    );
  }
}
