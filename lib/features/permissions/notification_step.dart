import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/extensions/l10n_extension.dart';
import '../../core/theme/app_icons.dart';
import '../../core/theme/doc_view_tokens.dart';
import '../../core/theme/doc_view_typography.dart';
import '../../shared/widgets/buttons/doc_buttons.dart';

/// Setup page that shows what notifications are for before Android asks.
class NotificationStep extends StatelessWidget {
  const NotificationStep({
    required this.onAllow,
    required this.onSkip,
    super.key,
  });

  final VoidCallback onAllow;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final l10n = context.l10n;
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight - 48),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ExcludeSemantics(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF5BA8FF), Color(0xFF1A4FD6)],
                    ),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: MediaQuery.withNoTextScaling(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 40, 16, 32),
                      child: Column(
                        children: [
                          _NotificationCard(
                            child: Row(
                              children: [
                                for (final (icon, label) in [
                                  (Icons.home_rounded, l10n.panelHome),
                                  (AppIcons.history, l10n.tabRecent),
                                  (AppIcons.bookmark, l10n.actionBookmark),
                                  (
                                    AppIcons.scanner,
                                    l10n.notificationActionScan,
                                  ),
                                  (
                                    Icons.search_rounded,
                                    l10n.notificationActionSearch,
                                  ),
                                ])
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Icon(
                                          icon,
                                          size: 24,
                                          color: tokens.primaryBlue,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          label,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: DocViewTypography.captionXs
                                              .copyWith(
                                                color: tokens.textPrimary,
                                                fontSize: 10.5,
                                                letterSpacing: 0,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          _NotificationCard(
                            child: Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                l10n.reminderContinueTitle,
                                style: DocViewTypography.bodyMd.copyWith(
                                  color: tokens.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 28),
                child: Column(
                  children: [
                    Text(
                      l10n.notificationStepTitle,
                      textAlign: TextAlign.center,
                      style: DocViewTypography.headlineLg.copyWith(
                        color: tokens.textPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      l10n.notificationStepBody,
                      textAlign: TextAlign.center,
                      style: DocViewTypography.bodyMd.copyWith(
                        color: tokens.textSecondary,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  DocPrimaryButton(
                    key: const Key('notification_step_allow'),
                    label: l10n.notificationStepAllow,
                    onPressed: onAllow,
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    key: const Key('notification_step_skip'),
                    onPressed: onSkip,
                    child: Text(
                      l10n.actionNotNow,
                      style: DocViewTypography.labelLg.copyWith(
                        color: tokens.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A notification as Android draws it: app icon and name above the content.
class _NotificationCard extends StatelessWidget {
  const _NotificationCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      decoration: BoxDecoration(
        color: tokens.surface,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(
                  'assets/docview_icon.png',
                  width: 20,
                  height: 20,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                AppConstants.appName,
                style: DocViewTypography.captionXs.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
