import 'package:flutter_test/flutter_test.dart';
import 'package:posyandu_app/main.dart';

void main() {
  testWidgets('Layar pilih peran tampil', (tester) async {
    await tester.pumpWidget(const PosyanduApp());

    expect(find.text('Posyandu'), findsOneWidget);
    expect(find.text('Saya Ibu / Orang Tua'), findsOneWidget);
    expect(find.text('Saya Kader / Nakes'), findsOneWidget);
  });
}
