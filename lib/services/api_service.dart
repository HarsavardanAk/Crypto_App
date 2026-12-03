import 'package:dio/dio.dart';
import '../models/coin.dart';

/// The URL is compile-time configurable so the same app works on an emulator,
/// a physical phone, and a production server.
const _defaultApiUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:8000/api',
);

class CryptoApiService {
  CryptoApiService({String? baseUrl})
    : _dio = Dio(
        BaseOptions(
          baseUrl: (baseUrl ?? _defaultApiUrl).replaceFirst(RegExp(r'/*$'), ''),
          connectTimeout: const Duration(seconds: 8),
          receiveTimeout: const Duration(seconds: 8),
          headers: {'Accept': 'application/json'},
        ),
      );
  final Dio _dio;
  Future<List<Coin>> getCoins({int page = 1}) async {
    final response = await _dio.get(
      '/coins',
      queryParameters: {'page': page, 'per_page': 50},
    );
    final data = response.data['data'] as List? ?? [];
    return data
        .whereType<Map>()
        .map((item) => Coin.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<List<Coin>> search(String query) async {
    final response = await _dio.get('/search', queryParameters: {'q': query});
    final data = response.data['data'];
    final results = data is Map ? data['coins'] as List? ?? [] : [];
    return results
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .where(
          (item) =>
              item['current_price'] is num && item['current_price'] > 0,
        )
        .map(Coin.fromJson)
        .toList();
  }
}
