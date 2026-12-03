import 'package:dio/dio.dart';

const _defaultApiUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:8000/api',
);

/// Centralized gateway used when the app is pointed at the FastAPI service.
/// Demo data remains available in the controller when this endpoint is offline.
class CryptoApiService {
  CryptoApiService({String? baseUrl})
    : _dio = Dio(
        BaseOptions(
          baseUrl:
              baseUrl ??
              _defaultApiUrl,
          connectTimeout: const Duration(seconds: 8),
          receiveTimeout: const Duration(seconds: 8),
          headers: {'Accept': 'application/json'},
        ),
      );
  final Dio _dio;
  Future<List<dynamic>> getCoins({int page = 1}) async =>
      (await _dio.get('/coins', queryParameters: {'page': page})).data['data']
          as List<dynamic>;
  Future<Map<String, dynamic>> getGlobal() async =>
      (await _dio.get('/market/global')).data['data'] as Map<String, dynamic>;
  Future<List<dynamic>> search(String query) async =>
      ((await _dio.get(
            '/search',
            queryParameters: {'q': query},
          )).data['data']['coins']
          as List<dynamic>);
  Future<Map<String, dynamic>> getChart(String id, String days) async =>
      (await _dio.get(
            '/coins/$id/chart',
            queryParameters: {'days': days},
          )).data['data']
          as Map<String, dynamic>;
}
