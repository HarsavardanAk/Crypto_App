import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../app/theme.dart';
class MiniChart extends StatelessWidget { final List<double> values; final bool isPositive; const MiniChart({super.key, required this.values, required this.isPositive}); @override Widget build(BuildContext context) => LineChart(LineChartData(minY: 0, maxY: 11, gridData: const FlGridData(show: false), titlesData: const FlTitlesData(show: false), borderData: FlBorderData(show: false), lineBarsData: [LineChartBarData(spots: [for (var i = 0; i < values.length; i++) FlSpot(i.toDouble(), values[i])], color: isPositive ? positive : negative, isCurved: true, barWidth: 2, dotData: const FlDotData(show: false))])); }
