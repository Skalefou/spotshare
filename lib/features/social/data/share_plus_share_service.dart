import 'dart:ui' show Rect;

import 'package:share_plus/share_plus.dart';

import '../domain/share_service.dart';

/// [ShareService] basé sur le package `share_plus`.
class SharePlusShareService implements ShareService {
  const SharePlusShareService(this._sharePlus);

  final SharePlus _sharePlus;

  @override
  Future<void> shareText(
    String text, {
    String? subject,
    ShareOrigin? origin,
  }) async {
    await _sharePlus.share(
      ShareParams(
        text: text,
        subject: subject,
        sharePositionOrigin: origin == null
            ? null
            : Rect.fromLTWH(origin.left, origin.top, origin.width, origin.height),
      ),
    );
  }
}
