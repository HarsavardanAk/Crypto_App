import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/coin.dart';
import '../services/api_service.dart';

class CryptoController extends GetxController {
  final api = CryptoApiService();
  final coins = <Coin>[].obs;
  final watchlist = <String>{}.obs;
  final query = ''.obs;
  final sort = 'Market Cap'.obs;
  final loading = true.obs;
  final usingDemoData = false.obs;
  final selectedTab = 0.obs;
  final searchController = TextEditingController();
  Timer? _debounce;
  int _searchRequestId = 0;
  @override
  void onInit() {
    super.onInit();
    loadCoins();
  }

  Future<void> loadCoins() async {
    loading.value = true;
    final prefs = await SharedPreferences.getInstance();
    watchlist.addAll(prefs.getStringList('watchlist') ?? []);
    try {
      final result = await api.getCoins();
      if (result.isEmpty) throw Exception();
      coins.assignAll(result);
      usingDemoData.value = false;
    } catch (_) {
      coins.assignAll(fallbackCoins);
      usingDemoData.value = true;
    } finally {
      loading.value = false;
    }
  }

  List<Coin> get filtered {
    final result = coins
        .where(
          (c) =>
              c.name.toLowerCase().contains(query.value.toLowerCase()) ||
              c.symbol.toLowerCase().contains(query.value.toLowerCase()),
        )
        .toList();
    if (sort.value == 'Price') {
      result.sort((a, b) => b.price.compareTo(a.price));
    }
    if (sort.value == '24h Change') {
      result.sort((a, b) => b.change.compareTo(a.change));
    }
    return result;
  }

  void searchChanged(String value) {
    _debounce?.cancel();
    final requestId = ++_searchRequestId;
    query.value = value;
    _debounce = Timer(const Duration(milliseconds: 350), () async {
      if (value.trim().isEmpty) {
        await loadCoins();
        return;
      }
      try {
        final result = await api.search(value.trim());
        if (requestId == _searchRequestId && query.value == value) {
          if (result.isNotEmpty) coins.assignAll(result);
        }
      } catch (_) {}
    });
  }

  Future<void> toggleWatchlist(Coin coin) async {
    final prefs = await SharedPreferences.getInstance();
    watchlist.contains(coin.id)
        ? watchlist.remove(coin.id)
        : watchlist.add(coin.id);
    await prefs.setStringList('watchlist', watchlist.toList());
  }

  @override
  void onClose() {
    _debounce?.cancel();
    searchController.dispose();
    super.onClose();
  }
}

const fallbackCoins = <Coin>[
  Coin(
    id: 'bitcoin',
    name: 'Bitcoin',
    symbol: 'BTC',
    image: '',
    price: 67240.2,
    change: 2.48,
    marketCap: 1324000000000,
    volume: 28400000000,
    sparkline: [4, 5, 4.5, 6, 5.4, 7, 6.7, 8.5, 8, 10],
  ),
  Coin(
    id: 'ethereum',
    name: 'Ethereum',
    symbol: 'ETH',
    image: '',
    price: 3520.84,
    change: 1.76,
    marketCap: 423000000000,
    volume: 14200000000,
    sparkline: [4, 4.3, 4.1, 5, 4.7, 5.5, 6.4, 6, 7.4, 8],
  ),
  Coin(
    id: 'solana',
    name: 'Solana',
    symbol: 'SOL',
    image: '',
    price: 184.72,
    change: 5.63,
    marketCap: 85400000000,
    volume: 4820000000,
    sparkline: [3, 3.5, 4, 3.8, 5, 4.8, 6.2, 7, 7.8, 9],
  ),
];
