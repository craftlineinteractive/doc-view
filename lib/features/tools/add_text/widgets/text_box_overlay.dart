import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/theme/doc_view_tokens.dart';
import '../../../../data/models/pdf_text_box.dart';
import '../../../../data/services/pdf/text_layout_engine.dart';

/// Interactive draggable, resizable, and rotatable text box widget overlaid on a PDF page.
///
/// Supports inline editing, dedicated move handle, rotation handle with live degree display,
/// horizontal side handles, vertical auto-expansion, and >= 48dp accessible touch targets.
class TextBoxOverlay extends StatefulWidget {
  const TextBoxOverlay({
    required this.box,
    required this.isSelected,
    required this.pageSize,
    required this.onTap,
    required this.onMoved,
    required this.onResized,
    required this.onTextChanged,
    required this.onDeleted,
    required this.onEditingComplete,
    this.onRotated,
    this.isEditing = false,
    this.scale = 1.0,
    super.key,
  });

  final PdfTextBox box;
  final bool isSelected;
  final Size pageSize;
  final double scale;
  final VoidCallback onTap;
  final ValueChanged<Rect> onMoved;
  final ValueChanged<Rect> onResized;
  final ValueChanged<String> onTextChanged;
  final VoidCallback onDeleted;
  final VoidCallback onEditingComplete;
  final ValueChanged<double>? onRotated;
  final bool isEditing;

  static const double minWidth = 60.0;
  static const double handleSize = 24.0;
  static const double touchTarget = 48.0;

  @override
  State<TextBoxOverlay> createState() => _TextBoxOverlayState();
}

class _TextBoxOverlayState extends State<TextBoxOverlay> {
  late TextEditingController _textController;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController(text: widget.box.text);
    _focusNode = FocusNode();

    if (widget.isEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _focusNode.requestFocus();
        }
      });
    }
  }

  @override
  void didUpdateWidget(TextBoxOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.box.text != widget.box.text && _textController.text != widget.box.text) {
      _textController.text = widget.box.text;
    }
    if (!oldWidget.isEditing && widget.isEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _focusNode.requestFocus();
        }
      });
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handlePanUpdate(DragUpdateDetails details) {
    final effectiveScale = widget.scale > 0 ? widget.scale : 1.0;
    var newLeft = widget.box.bounds.left + (details.delta.dx / effectiveScale);
    var newTop = widget.box.bounds.top + (details.delta.dy / effectiveScale);

    newLeft = newLeft.clamp(0.0, (widget.pageSize.width - widget.box.bounds.width).clamp(0.0, double.infinity));
    newTop = newTop.clamp(0.0, (widget.pageSize.height - widget.box.bounds.height).clamp(0.0, double.infinity));

    final newRect = Rect.fromLTWH(
      newLeft,
      newTop,
      widget.box.bounds.width,
      widget.box.bounds.height,
    );
    widget.onMoved(newRect);
  }

  void _handleSideResize(DragUpdateDetails details, {required bool isRight}) {
    final maxWidth = widget.pageSize.width;
    final effectiveScale = widget.scale > 0 ? widget.scale : 1.0;
    final deltaX = details.delta.dx / effectiveScale;
    var newWidth = widget.box.bounds.width + (isRight ? deltaX : -deltaX);
    newWidth = newWidth.clamp(TextBoxOverlay.minWidth, maxWidth);

    var newLeft = isRight ? widget.box.bounds.left : widget.box.bounds.right - newWidth;
    newLeft = newLeft.clamp(0.0, widget.pageSize.width - newWidth);

    // Recompute height from new width using TextLayoutEngine
    final layout = TextLayoutEngine.layoutText(
      text: widget.box.text.isEmpty ? ' ' : widget.box.text,
      fontSize: widget.box.fontSize,
      isBold: widget.box.isBold,
      isItalic: widget.box.isItalic,
      maxWidth: newWidth,
      alignment: widget.box.alignment,
    );

    final newHeight = layout.totalHeight.clamp(widget.box.fontSize * 1.5, widget.pageSize.height);
    final newRect = Rect.fromLTWH(newLeft, widget.box.bounds.top, newWidth, newHeight);
    widget.onResized(newRect);
  }

  void _handleRotateUpdate(DragUpdateDetails details) {
    if (widget.onRotated == null) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      final boxCenterGlobal = renderBox.localToGlobal(
        Offset(widget.box.bounds.width / 2, widget.box.bounds.height / 2),
      );
      final touchGlobal = details.globalPosition;
      final dx = touchGlobal.dx - boxCenterGlobal.dx;
      final dy = touchGlobal.dy - boxCenterGlobal.dy;

      // Top vector (0, -1) corresponds to 0 degrees
      var deg = (math.atan2(dy, dx) * 180.0 / math.pi) + 90.0;
      if (deg < 0) deg += 360.0;
      deg = deg % 360.0;

      // Snap to 0, 45, 90, 135, 180, 225, 270, 315 if within threshold
      if (deg < 4 || deg > 356) {
        deg = 0.0;
      } else if ((deg - 90).abs() < 4) {
        deg = 90.0;
      } else if ((deg - 180).abs() < 4) {
        deg = 180.0;
      } else if ((deg - 270).abs() < 4) {
        deg = 270.0;
      } else if ((deg - 45).abs() < 3) {
        deg = 45.0;
      } else if ((deg - 135).abs() < 3) {
        deg = 135.0;
      } else if ((deg - 225).abs() < 3) {
        deg = 225.0;
      } else if ((deg - 315).abs() < 3) {
        deg = 315.0;
      }

      widget.onRotated!(deg);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final bounds = widget.box.bounds;

    final textStyle = TextStyle(
      fontFamily: 'Arimo',
      fontSize: widget.box.fontSize,
      color: Color(widget.box.colorValue),
      fontWeight: widget.box.isBold ? FontWeight.bold : FontWeight.normal,
      fontStyle: widget.box.isItalic ? FontStyle.italic : FontStyle.normal,
      height: 1.25,
    );

    return Positioned(
      left: bounds.left,
      top: bounds.top,
      width: bounds.width,
      height: bounds.height,
      child: RepaintBoundary(
        child: Transform.rotate(
          angle: widget.box.rotationDegrees * math.pi / 180.0,
          alignment: Alignment.center,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Body & drag gesture area
              GestureDetector(
                onTap: widget.onTap,
                onPanUpdate: widget.isSelected ? _handlePanUpdate : null,
                child: Container(
                  width: bounds.width,
                  height: bounds.height,
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(
                    color: widget.isSelected
                        ? tokens.primaryBlue.withValues(alpha: 0.08)
                        : Colors.transparent,
                    border: Border.all(
                      color: widget.isSelected ? tokens.primaryBlue : Colors.transparent,
                      width: widget.isSelected ? 1.5 : 0.0,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: widget.isEditing
                      ? TextField(
                          controller: _textController,
                          focusNode: _focusNode,
                          style: textStyle,
                          textAlign: widget.box.alignment,
                          maxLines: null,
                          keyboardType: TextInputType.multiline,
                          maxLength: PdfTextBox.maxCharactersPerBox,
                          buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                            hintText: context.l10n.addTextPlaceholder,
                            hintStyle: textStyle.copyWith(
                              color: tokens.textSecondary.withValues(alpha: 0.5),
                            ),
                          ),
                          onChanged: (val) {
                            widget.onTextChanged(val);
                          },
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) {
                            _focusNode.unfocus();
                            widget.onEditingComplete();
                          },
                          onEditingComplete: () {
                            _focusNode.unfocus();
                            widget.onEditingComplete();
                          },
                          onTapOutside: (_) {
                            _focusNode.unfocus();
                            widget.onEditingComplete();
                          },
                        )
                      : Text(
                          widget.box.text.isEmpty
                              ? context.l10n.addTextPlaceholder
                              : widget.box.text,
                          style: widget.box.text.isEmpty
                              ? textStyle.copyWith(
                                  color: tokens.textSecondary.withValues(alpha: 0.5),
                                )
                              : textStyle,
                          textAlign: widget.box.alignment,
                        ),
                ),
              ),

              if (widget.isSelected && !widget.isEditing) ...[
                // Dedicated Move icon handle (top-left, >= 48dp hit area)
                Positioned(
                  left: -24,
                  top: -24,
                  child: GestureDetector(
                    key: const Key('text_box_move_handle'),
                    behavior: HitTestBehavior.opaque,
                    onPanUpdate: _handlePanUpdate,
                    child: Container(
                      width: TextBoxOverlay.touchTarget,
                      height: TextBoxOverlay.touchTarget,
                      alignment: Alignment.center,
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: tokens.primaryBlue,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.25),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.open_with,
                          size: 15,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),

                // Delete button (top-right, >= 48dp hit area)
                Positioned(
                  right: -24,
                  top: -24,
                  child: GestureDetector(
                    key: const Key('text_box_delete_handle'),
                    behavior: HitTestBehavior.opaque,
                    onTap: widget.onDeleted,
                    child: Container(
                      width: TextBoxOverlay.touchTarget,
                      height: TextBoxOverlay.touchTarget,
                      alignment: Alignment.center,
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.error,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.25),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),

                // Rotate stem line
                Positioned(
                  top: -16,
                  left: bounds.width / 2 - 0.75,
                  width: 1.5,
                  height: 16,
                  child: Container(color: tokens.primaryBlue),
                ),

                // Rotate button handle (top-center, >= 48dp hit area)
                Positioned(
                  top: -40,
                  left: bounds.width / 2 - 24,
                  child: GestureDetector(
                    key: const Key('text_box_rotate_handle'),
                    behavior: HitTestBehavior.opaque,
                    onPanUpdate: _handleRotateUpdate,
                    child: Container(
                      width: TextBoxOverlay.touchTarget,
                      height: TextBoxOverlay.touchTarget,
                      alignment: Alignment.center,
                      child: Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: tokens.surface,
                          shape: BoxShape.circle,
                          border: Border.all(color: tokens.primaryBlue, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.rotate_right,
                          size: 16,
                          color: tokens.primaryBlue,
                        ),
                      ),
                    ),
                  ),
                ),

                // Live degree pill badge above rotate button
                Positioned(
                  top: -64,
                  left: bounds.width / 2 - 36,
                  width: 72,
                  child: Center(
                    child: Container(
                      key: const Key('text_box_degree_badge'),
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: tokens.textPrimary.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${widget.box.rotationDegrees.round()}°',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                // Left side resize handle (hit area >= 48dp)
                Positioned(
                  left: -24,
                  top: bounds.height / 2 - 24,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onPanUpdate: (d) => _handleSideResize(d, isRight: false),
                    child: Container(
                      width: TextBoxOverlay.touchTarget,
                      height: TextBoxOverlay.touchTarget,
                      alignment: Alignment.center,
                      child: Container(
                        width: 8,
                        height: 24,
                        decoration: BoxDecoration(
                          color: tokens.primaryBlue,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: Colors.white, width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 3,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Right side resize handle (hit area >= 48dp)
                Positioned(
                  right: -24,
                  top: bounds.height / 2 - 24,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onPanUpdate: (d) => _handleSideResize(d, isRight: true),
                    child: Container(
                      width: TextBoxOverlay.touchTarget,
                      height: TextBoxOverlay.touchTarget,
                      alignment: Alignment.center,
                      child: Container(
                        width: 8,
                        height: 24,
                        decoration: BoxDecoration(
                          color: tokens.primaryBlue,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: Colors.white, width: 1.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 3,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
