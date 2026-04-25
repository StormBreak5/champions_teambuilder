import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:champions_teambuilder/main.dart';

void main() {
  testWidgets('App smoke test — renderiza sem erros', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ChampionsApp(),
      ),
    );

    // Verifica que o app renderiza sem exceções
    expect(find.text('Champions Team Builder'), findsOneWidget);
  });
}
