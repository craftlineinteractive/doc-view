import 'package:flutter/material.dart';

import '../../../core/theme/app_icons.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';

/// Rounded card for a group of settings rows, with inset row dividers.
class SettingsGroupCard extends StatelessWidget {
  final List<Widget> children;

  const SettingsGroupCard({
    super.key,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    if (children.isEmpty) {
      return const SizedBox.shrink();
    }

    final dividedChildren = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      dividedChildren.add(children[i]);
      if (i < children.length - 1) {
        dividedChildren.add(
          Divider(
            height: 0.5,
            thickness: 0.5,
            indent: 58,
            color: tokens.hairline,
          ),
        );
      }
    }

    return Material(
      color: tokens.surface,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: dividedChildren,
      ),
    );
  }
}

/// Settings row: white glyph on a small coloured square, title, optional
/// subtitle and a trailing chevron. At least 54pt high.
class SettingsRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Color? iconColor;
  final Color? iconBgColor;

  const SettingsRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.onLongPress,
    this.iconColor,
    this.iconBgColor,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final effectiveTrailing = trailing ??
        (onTap != null
            ? Icon(
                AppIcons.chevronRight,
                size: 20,
                color: tokens.textSecondary,
              )
            : null);

    return Semantics(
      button: onTap != null || onLongPress != null,
      label: subtitle != null ? '$title, $subtitle' : title,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          onLongPress: onLongPress,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 54),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: iconBgColor ?? tokens.primaryBlue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      icon,
                      color: iconColor ?? Colors.white,
                      size: 19,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: DocViewTypography.titleMd.copyWith(
                            color: tokens.textPrimary,
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            height: 1.25,
                            letterSpacing: -0.2,
                          ),
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            subtitle!,
                            style: DocViewTypography.bodySm.copyWith(
                              color: tokens.textSecondary,
                              fontSize: 13,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (effectiveTrailing != null) ...[
                    const SizedBox(width: 8),
                    effectiveTrailing,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small uppercase label above a group card.
class SettingsSectionHeader extends StatelessWidget {
  final String title;

  const SettingsSectionHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 7),
      child: Text(
        title.toUpperCase(),
        style: DocViewTypography.sectionHeader.copyWith(
          color: tokens.sectionHeader,
        ),
      ),
    );
  }
}

