class Coin {
  final String id, name, symbol, image;
  final double price, change, marketCap, volume;
  final List<double> sparkline;
  const Coin({
    required this.id,
    required this.name,
    required this.symbol,
    required this.image,
    required this.price,
    required this.change,
    required this.marketCap,
    required this.volume,
    this.sparkline = const [],
  });
  factory Coin.fromJson(Map<String, dynamic> json) => Coin(
    id: json['id'] as String? ?? '',
    name: json['name'] as String? ?? 'Unknown asset',
    symbol: (json['symbol'] as String? ?? '').toUpperCase(),
    image: json['image'] as String? ?? '',
    price: _number(json['current_price']),
    change: _number(json['price_change_percentage_24h']),
    marketCap: _number(json['market_cap']),
    volume: _number(json['total_volume']),
    sparkline:
        ((json['sparkline_in_7d'] as Map?)?['price'] as List?)
            ?.map(_number)
            .toList() ??
        const [],
  );
  static double _number(dynamic value) =>
      value is num ? value.toDouble() : double.tryParse('$value') ?? 0;
}
