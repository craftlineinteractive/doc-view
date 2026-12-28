import 'package:flutter/material.dart';

import '../../../core/theme/app_icons.dart';
import '../../../core/theme/doc_view_tokens.dart';

/// Small gold crown on something that belongs to Premium.
class CrownBadge extends StatelessWidget {
  const CrownBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: const EdgeInsets.all(3.5),
      decoration: BoxDecoration(
        color: tokens.premiumGold,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: tokens.premiumGold.withValues(alpha: 0.45),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: const Icon(AppIcons.crown, size: 11, color: Colors.white),
    );
  }
}
