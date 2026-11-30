import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spotshare/core/l10n/l10n.dart';
import 'package:spotshare/core/riverpod/retry_policy.dart';
import 'package:spotshare/core/theme/app_theme.dart';

/// Monte [widget] dans un MaterialApp minimal (thème + traductions),
/// avec d'éventuels overrides Riverpod.
extension PumpApp on WidgetTester {
  Future<void> pumpApp(
    Widget widget, {
    List<Override> overrides = const [],
    Locale locale = const Locale('en'),
  }) {
    return pumpWidget(
      ProviderScope(
        overrides: overrides,
        // Même politique de relance que l'application (voir main.dart).
        retry: appRetryPolicy,
        child: MaterialApp(
          theme: AppTheme.light,
          locale: locale,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: widget,
        ),
      ),
    );
  }
}
