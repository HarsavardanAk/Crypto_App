import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../app/theme.dart';
import '../models/coin.dart';

class CoinLogo extends StatelessWidget {
  final Coin coin;
  const CoinLogo({super.key, required this.coin});
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: coin.image.isEmpty
        ? fallback()
        : CachedNetworkImage(
            imageUrl: coin.image,
            width: 40,
            height: 40,
            fit: BoxFit.cover,
            errorWidget: (_, _, _) => fallback(),
          ),
  );
  Widget fallback() => Container(
    width: 40,
    height: 40,
    color: border,
    alignment: Alignment.center,
    child: Text(
      coin.symbol.isEmpty ? '?' : coin.symbol[0],
      style: const TextStyle(color: gold, fontWeight: FontWeight.bold),
    ),
  );
}
