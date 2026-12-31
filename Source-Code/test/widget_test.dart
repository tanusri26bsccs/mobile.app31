import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('App shell renders pet telehealth navigation', (tester) async {
    await tester.pumpWidget(const PetTelehealthApp());
    expect(find.text('Welcome to PawCare'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Vets'), findsOneWidget);
    expect(find.text('Pets'), findsOneWidget);
    expect(find.text('Records'), findsOneWidget);
  });
}
