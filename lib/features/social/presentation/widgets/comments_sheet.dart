import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/async_value_widget.dart';
import '../social_providers.dart';
import 'comment_composer.dart';
import 'comment_tile.dart';

/// Ouvre le fil de commentaires d'un spot dans une feuille du bas.
Future<void> showCommentsSheet(BuildContext context, String spotId) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => Padding(
      // Remonte la feuille au-dessus du clavier.
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        maxChildSize: 0.95,
        builder: (context, scrollController) => CommentsSheet(
          spotId: spotId,
          scrollController: scrollController,
        ),
      ),
    ),
  );
}

class CommentsSheet extends StatelessWidget {
  const CommentsSheet({
    required this.spotId,
    required this.scrollController,
    super.key,
  });

  final String spotId;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          context.l10n.commentsAction,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        const Divider(height: 1),
        Expanded(
          child: _CommentsList(
            spotId: spotId,
            scrollController: scrollController,
          ),
        ),
        const Divider(height: 1),
        CommentComposer(spotId: spotId),
      ],
    );
  }
}

/// Seule cette liste écoute les commentaires : un nouveau message ne
/// reconstruit pas le champ de saisie (qui garderait sinon son focus mal).
class _CommentsList extends ConsumerWidget {
  const _CommentsList({required this.spotId, required this.scrollController});

  final String spotId;
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncValueWidget(
      value: ref.watch(spotCommentsProvider(spotId)),
      onRetry: () => ref.invalidate(spotCommentsProvider(spotId)),
      data: (comments) => comments.isEmpty
          ? ListView(
              // Même vide, la liste suit le scrollController pour que
              // le glissement agrandisse / ferme la feuille.
              controller: scrollController,
              children: [
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    context.l10n.commentsEmpty,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            )
          : ListView.builder(
              controller: scrollController,
              itemCount: comments.length,
              itemBuilder: (context, index) =>
                  CommentTile(comment: comments[index]),
            ),
    );
  }
}
