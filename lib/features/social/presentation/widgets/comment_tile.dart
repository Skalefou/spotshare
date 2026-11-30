import 'package:material_ui/material_ui.dart';

import '../../../profile/presentation/widgets/user_avatar.dart';
import '../../domain/comment.dart';

class CommentTile extends StatelessWidget {
  const CommentTile({required this.comment, super.key});

  final Comment comment;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final date = MaterialLocalizations.of(context)
        .formatShortDate(comment.createdAt);
    return ListTile(
      leading: UserAvatar(
        name: comment.authorName,
        imageUrl: comment.authorAvatarUrl,
        radius: 18,
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(comment.authorName, style: theme.textTheme.titleSmall),
          ),
          Text(date, style: theme.textTheme.bodySmall),
        ],
      ),
      subtitle: Text(comment.text),
    );
  }
}
