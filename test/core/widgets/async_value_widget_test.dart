import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/core/widgets/async_value_widget.dart';

import '../../helpers/pump_app.dart';

void main() {
  Widget build(AsyncValue<String> value, {VoidCallback? onRetry}) =>
      AsyncValueWidget<String>(value: value, data: Text.new, onRetry: onRetry);

  testWidgets('shows a spinner while loading', (tester) async {
    await tester.pumpApp(build(const AsyncLoading()));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows the data', (tester) async {
    await tester.pumpApp(build(const AsyncData('hello')));
    expect(find.text('hello'), findsOneWidget);
  });

  testWidgets('shows a localized error and calls onRetry', (tester) async {
    var retried = false;
    await tester.pumpApp(
      build(
        const AsyncError(NetworkFailure(), StackTrace.empty),
        onRetry: () => retried = true,
      ),
    );
    expect(find.text('No network connection.'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    expect(retried, isTrue);
  });
}
