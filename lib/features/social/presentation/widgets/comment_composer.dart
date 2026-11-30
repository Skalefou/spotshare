import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/snackbars.dart';
import '../../domain/comment_validators.dart';
import '../controllers/add_comment_controller.dart';

/// Champ de saisie + bouton d'envoi, en bas de la feuille de commentaires.
class CommentComposer extends ConsumerStatefulWidget {
  const CommentComposer({required this.spotId, super.key});

  final String spotId;

  @override
  ConsumerState<CommentComposer> createState() => _CommentComposerState();
}

class _CommentComposerState extends ConsumerState<CommentComposer> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final l10n = context.l10n;
    switch (CommentValidators.text(_text.text)) {
      case CommentError.empty:
        return;
      case CommentError.tooLong:
        showInfoSnackBar(
          context,
          l10n.textTooLong(CommentValidators.maxLength),
        );
        return;
      case null:
        final sent = await ref
            .read(addCommentControllerProvider(widget.spotId).notifier)
            .send(_text.text);
        if (sent) _text.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = addCommentControllerProvider(widget.spotId);
    ref.listen(provider, (_, state) {
      if (state case AsyncError(:final error)) {
        showErrorSnackBar(context, error);
      }
    });
    final isSending = ref.watch(provider.select((s) => s.isLoading));
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _text,
              enabled: !isSending,
              minLines: 1,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: l10n.commentHint,
                isDense: true,
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.send,
            onPressed: isSending ? null : _send,
            icon: const Icon(Icons.send),
          ),
        ],
      ),
    );
  }
}
