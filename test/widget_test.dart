import 'package:flutter_test/flutter_test.dart';
import 'package:s250481/main.dart';

void main() {
  testWidgets('La page d’accueil affiche le nom de la boutique', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const IbraStoreApp());

    expect(find.text('IBRA STORE'), findsNWidgets(2));
    expect(find.text('Voir le catalogue'), findsOneWidget);
  });
}
