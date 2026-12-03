import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:spotshare/features/social/data/social_data_providers.dart';
import 'package:spotshare/features/social/presentation/widgets/share_spot_button.dart';

import '../../../helpers/fakes.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late MockShareService service;

  setUp(() => service = MockShareService());

  void stubShare(Future<void> Function() answer) => when(
        () => service.shareText(
          any(),
          subject: any(named: 'subject'),
          origin: any(named: 'origin'),
        ),
      ).thenAnswer((_) => answer());

  Future<void> pumpButton(WidgetTester tester) => tester.pumpApp(
        Scaffold(body: Center(child: ShareSpotButton(spot: testSpot))),
        overrides: [shareServiceProvider.overrideWithValue(service)],
      );

  testWidgets('opens the share sheet with a localized message and the link',
      (tester) async {
    stubShare(() async {});
    await pumpButton(tester);

    await tester.tap(find.byTooltip('Share'));
    await tester.pump();

    final captured = verify(
      () => service.shareText(
        captureAny(),
        subject: testSpot.title,
        origin: captureAny(named: 'origin'),
      ),
    ).captured;
    expect(
      captured[0],
      'Check out “${testSpot.title}” on SpotShare: '
      'https://spotshare-a403d.web.app/spot/${testSpot.id}',
    );
    // L'ancre (iPad) est bien la position du bouton.
    expect(captured[1], isNotNull);
  });

  testWidgets('shows an error when sharing fails', (tester) async {
    stubShare(() async => throw PlatformException(code: 'unavailable'));
    await pumpButton(tester);

    await tester.tap(find.byTooltip('Share'));
    await tester.pump();

    expect(find.byType(SnackBar), findsOneWidget);
  });
}
