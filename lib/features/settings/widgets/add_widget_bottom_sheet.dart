import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extensions/l10n_extension.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/doc_view_tokens.dart';
import '../../../core/theme/doc_view_typography.dart';
import '../../../data/services/billing/billing_providers.dart';
import '../../../data/services/widgets/widget_data_store.dart';
import '../../../shared/widgets/badges/crown_badge.dart';
import '../../../shared/widgets/buttons/doc_buttons.dart';
import '../../../shared/widgets/dialogs/doc_dialog.dart';
import '../../../shared/widgets/sheets/doc_bottom_sheet.dart';
import 'widget_previews.dart';

/// Modal bottom sheet allowing users to preview and pin Doc View home screen widgets.
class AddWidgetBottomSheet extends ConsumerStatefulWidget {
  const AddWidgetBottomSheet({
    super.key,
    this.widgetDataStoreOverride,
  });

  final WidgetDataStore? widgetDataStoreOverride;

  static Future<void> show(
    BuildContext context, {
    WidgetDataStore? widgetDataStoreOverride,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => AddWidgetBottomSheet(
        widgetDataStoreOverride: widgetDataStoreOverride,
      ),
    );
  }

  @override
  ConsumerState<AddWidgetBottomSheet> createState() => _AddWidgetBottomSheetState();
}

class _AddWidgetBottomSheetState extends ConsumerState<AddWidgetBottomSheet> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isAdding = false;

  WidgetDataStore get _store =>
      widget.widgetDataStoreOverride ?? ref.read(widgetDataStoreProvider);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _openPremium() => openPremium(GoRouter.of(context));

  Future<void> _onAddWidgetPressed() async {
    if (_isAdding) return;
    setState(() => _isAdding = true);

    final isSupported = await _store.isPinSupported();
    if (!mounted) return;

    if (isSupported) {
      await _store.requestPinWidget(HomeWidgetKind.values[_currentPage].id);
      if (mounted) {
        Navigator.of(context).pop();
      }
    } else {
      setState(() => _isAdding = false);
      if (mounted) {
        showDialog<void>(
          context: context,
          builder: (dialogCtx) => DocDialog(
            title: context.l10n.addWidgetManualTitle,
            body: context.l10n.addWidgetManualMessage,
            confirmLabel: context.l10n.actionConfirm,
            onConfirm: () => Navigator.of(dialogCtx).pop(),
            onCancel: () => Navigator.of(dialogCtx).pop(),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final premiumLocked = ref.watch(premiumLockedProvider);
    final isLocked =
        premiumLocked && HomeWidgetKind.values[_currentPage].isPremium;

    return DocBottomSheet(
      key: const Key('add_widget_bottom_sheet'),
      title: context.l10n.addWidgetSheetTitle,
      showCloseButton: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            context.l10n.addWidgetSheetSubtitle,
            style: DocViewTypography.bodyMedium.copyWith(
              color: tokens.textSecondary,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 16),

          // One page for each widget
          SizedBox(
            height: MediaQuery.textScalerOf(context).scale(1.0) >= 1.4 ? 380 : 330,
            child: PageView(
              controller: _pageController,
              key: const Key('add_widget_page_view'),
              onPageChanged: (page) {
                setState(() => _currentPage = page);
              },
              children: [
                for (final kind in HomeWidgetKind.values)
                  _buildCard(kind, tokens, premiumLocked && kind.isPremium),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Page indicator dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final kind in HomeWidgetKind.values)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: _buildPageDot(kind.index, tokens),
                ),
            ],
          ),
          const SizedBox(height: 20),

          // Sticky action button
          DocPrimaryButton(
            key: const Key('add_widget_primary_button'),
            label: isLocked
                ? context.l10n.premiumPagesGateUpgrade
                : context.l10n.addWidgetButton,
            isLoading: _isAdding,
            onPressed: isLocked ? _openPremium : _onAddWidgetPressed,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildPageDot(int index, DocViewTokens tokens) {
    final isActive = _currentPage == index;
    return AnimatedContainer(
      key: Key('widget_page_indicator_$index'),
      duration: const Duration(milliseconds: 200),
      width: isActive ? 20 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? tokens.primaryBlue : tokens.hairline,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildCard(HomeWidgetKind kind, DocViewTokens tokens, bool isLocked) {
    final l10n = context.l10n;
    final card = Padding(
      key: Key('widget_card_${kind.id}'),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The widget on a piece of home screen
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: tokens.blueTint,
                borderRadius: BorderRadius.circular(24),
              ),
              child: ExcludeSemantics(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: MediaQuery.withNoTextScaling(
                    child: HomeWidgetPreview(kind: kind),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        kind.title(l10n),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: DocViewTypography.headlineSm.copyWith(
                          color: tokens.textPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                    ),
                    if (isLocked) ...[
                      const SizedBox(width: 8),
                      const CrownBadge(),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: tokens.blueTint,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  kind.size(l10n),
                  textDirection: TextDirection.ltr,
                  style: DocViewTypography.labelMd.copyWith(
                    color: tokens.primaryBlue,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            kind.description(l10n),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: DocViewTypography.bodyMd.copyWith(
              color: tokens.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
    if (!isLocked) return card;
    return Semantics(
      button: true,
      hint: l10n.premiumPagesGateUpgrade,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _openPremium,
        child: card,
      ),
    );
  }
}
