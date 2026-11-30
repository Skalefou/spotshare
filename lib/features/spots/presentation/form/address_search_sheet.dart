import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/async_value_widget.dart';
import '../../domain/geocoding_repository.dart';
import 'spot_form_providers.dart';

/// Recherche d'adresse. Retourne le lieu choisi, ou `null`.
Future<Place?> showAddressSearchSheet(BuildContext context) {
  return showModalBottomSheet<Place>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: const SizedBox(height: 480, child: AddressSearchSheet()),
    ),
  );
}

class AddressSearchSheet extends StatefulWidget {
  const AddressSearchSheet({super.key});

  @override
  State<AddressSearchSheet> createState() => _AddressSearchSheetState();
}

class _AddressSearchSheetState extends State<AddressSearchSheet> {
  /// Texte recherché, mis à jour 400 ms après la dernière frappe
  /// (« debounce ») : on n'appelle pas la Cloud Function à chaque lettre.
  final _query = ValueNotifier<String>('');
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _query.dispose();
    super.dispose();
  }

  void _onChanged(String text) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 400),
      () => _query.value = text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            autofocus: true,
            onChanged: _onChanged,
            decoration: InputDecoration(
              hintText: context.l10n.searchAddressHint,
              prefixIcon: const Icon(Icons.search),
            ),
          ),
        ),
        Expanded(
          child: ValueListenableBuilder<String>(
            valueListenable: _query,
            builder: (context, query, _) => _AddressResults(query: query),
          ),
        ),
      ],
    );
  }
}

class _AddressResults extends ConsumerWidget {
  const _AddressResults({required this.query});

  final String query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (query.length < 3) return const SizedBox.shrink();
    return AsyncValueWidget(
      value: ref.watch(addressSearchProvider(query)),
      onRetry: () => ref.invalidate(addressSearchProvider(query)),
      data: (places) => places.isEmpty
          ? Center(child: Text(context.l10n.noAddressFound))
          : ListView.builder(
              itemCount: places.length,
              itemBuilder: (context, index) => ListTile(
                leading: const Icon(Icons.place_outlined),
                title: Text(places[index].label),
                onTap: () => Navigator.of(context).pop(places[index]),
              ),
            ),
    );
  }
}
