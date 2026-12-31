import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('App shell renders Home, About, Services, and Login navigation',
      (tester) async {
    await tester.pumpWidget(const PetTelehealthApp());
    expect(find.text('Welcome to PawCare'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
