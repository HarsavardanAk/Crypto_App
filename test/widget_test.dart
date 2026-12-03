import 'package:flutter_test/flutter_test.dart';
import 'package:crypto_app/main.dart';

void main() {
  testWidgets('CryptoPulse renders its navigation shell', (tester) async {
    await tester.pumpWidget(const CryptoPulse());
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('CryptoPulse'), findsOneWidget);
    expect(find.text('Markets'), findsOneWidget);
    expect(find.text('Watchlist'), findsOneWidget);
  });
}
