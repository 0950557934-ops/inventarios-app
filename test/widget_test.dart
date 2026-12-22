import 'package:flutter_test/flutter_test.dart';
import 'package:inventarios_app/app.dart';

void main() {
  testWidgets('Carga la pantalla inicial de Inventarios', (tester) async {
    await tester.pumpWidget(const InventariosApp());

    expect(find.text('Inventarios'), findsOneWidget);
    expect(find.text('App base y tema Material 3 listos'), findsOneWidget);
  });
}