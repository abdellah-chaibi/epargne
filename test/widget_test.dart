import 'package:flutter_test/flutter_test.dart';

import 'package:epargne/main.dart';

void main() {
  testWidgets('affiche la navigation principale', (tester) async {
    await tester.pumpWidget(const EpargneApp());

    expect(find.text('Profil'), findsOneWidget);
    expect(find.text('Calcul'), findsOneWidget);
    expect(find.text('Opérations'), findsOneWidget);
  });
}
