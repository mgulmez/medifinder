import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medifinder/app/states/error_state.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('Retry butonuna basınca onRetry çağrılır', (tester) async {
    var retried = false;

    await tester.pumpWidget(
      wrapForTest(ErrorState(onRetry: () => retried = true)),
    );

    // Yerelleştirilmiş "Retry" etiketli butonu bul ve tıkla.
    final retryButton = find.widgetWithText(FilledButton, 'Retry');
    expect(retryButton, findsOneWidget);

    await tester.tap(retryButton);
    expect(retried, isTrue);
  });

  testWidgets('onRetry yoksa buton gösterilmez', (tester) async {
    await tester.pumpWidget(wrapForTest(const ErrorState()));
    expect(find.widgetWithText(FilledButton, 'Retry'), findsNothing);
  });
}
