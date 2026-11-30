import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'error_view.dart';

/// Affiche un [AsyncValue] en gérant explicitement chaque état :
/// - Loading (y compris l'état initial, avant la première donnée)
/// - Error (avec « Réessayer » si [onRetry] est fourni)
/// - Data
///
/// `AsyncValue` est une sealed class : le `switch` ci-dessous est exhaustif.
/// L'[AnimatedSwitcher] fait un fondu entre les états au lieu d'un saut brutal.
class AsyncValueWidget<T> extends StatelessWidget {
  const AsyncValueWidget({
    required this.value,
    required this.data,
    this.onRetry,
    this.loading,
    super.key,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback? onRetry;

  /// Widget de chargement personnalisé (skeleton…). Par défaut : spinner.
  final Widget? loading;

  @override
  Widget build(BuildContext context) {
    final Widget child = switch (value) {
      AsyncData(:final value) => KeyedSubtree(
          key: const ValueKey('data'),
          child: data(value),
        ),
      AsyncError(:final error) => ErrorView(
          key: const ValueKey('error'),
          error: error,
          onRetry: onRetry,
        ),
      AsyncLoading() => KeyedSubtree(
          key: const ValueKey('loading'),
          child: loading ?? const Center(child: CircularProgressIndicator()),
        ),
    };
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: child,
    );
  }
}
