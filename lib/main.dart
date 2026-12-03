import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/theme.dart';
import 'controllers/crypto_controller.dart';
import 'pages/home_page.dart';
import 'pages/markets_page.dart';
import 'pages/watchlist_page.dart';
import 'pages/search_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(CryptoController());
  runApp(const CryptoPulse());
}

class CryptoPulse extends StatelessWidget {
  const CryptoPulse({super.key});
  @override
  Widget build(BuildContext context) => GetMaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'CryptoPulse',
    theme: AppTheme.dark,
    home: const Shell(),
  );
}

class Shell extends StatelessWidget {
  const Shell({super.key});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<CryptoController>();
    return Obx(
      () => Scaffold(
        body: SafeArea(
          child: IndexedStack(
            index: c.selectedTab.value,
            children: const [
              HomePage(),
              MarketsPage(),
              WatchlistPage(),
              SearchPage(),
            ],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: c.selectedTab.value,
          onDestinationSelected: (index) => c.selectedTab.value = index,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined),
              label: 'Markets',
            ),
            NavigationDestination(
              icon: Icon(Icons.bookmark_border),
              label: 'Watchlist',
            ),
            NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          ],
        ),
      ),
    );
  }
}
