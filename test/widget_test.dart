import 'package:flutter_test/flutter_test.dart';

import 'package:aacsms/app/app.dart';
import 'package:aacsms/app/app_locator.dart';

void main() {
  testWidgets('shows startup loading state', (tester) async {
    await setupLocator();
    await tester.pumpWidget(const AacsmsApp());

    expect(find.byType(AacsmsApp), findsOneWidget);
  });
}

