import 'package:flutter/material.dart';

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/theme/doc_view_tokens.dart';

/// The spinning circle that every viewer shows while its file opens.
class ReaderLoading extends StatelessWidget {
  const ReaderLoading({this.color, super.key});

  /// Defaults to the brand blue.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: color ?? context.tokens.primaryBlue,
        strokeCap: StrokeCap.round,
        semanticsLabel: context.l10n.viewerOpeningDocument,
      ),
    );
  }
}
