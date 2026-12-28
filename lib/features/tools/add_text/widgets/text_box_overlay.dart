import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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
    this.onMoveEnd,
    this.onResizeEnd,
    this.onRotateEnd,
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
  final ValueChanged<Rect>? onMoveEnd;
  final ValueChanged<Rect>? onResizeEnd;
  final ValueChanged<double>? onRotateEnd;
  final bool isEditing;

  static const double minWidth = 60.0;
  static const double handleSize = 24.0;
  static const double touchTarget = 48.0;
  static const double handleMargin = 80.0;

  @override
  State<TextBoxOverlay> createState() => _TextBoxOverlayState();
}

class _TextBoxOverlayState extends State<TextBoxOverlay> {
  late TextEditingController _textController;
  late FocusNode _focusNode;
  late Rect _currentBounds;
  late double _currentRotation;

  @override
  void initState() {
    super.initState();
    _currentBounds = widget.box.bounds;
    _currentRotation = widget.box.rotationDegrees;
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
    if (oldWidget.box.bounds != widget.box.bounds) {
      _currentBounds = widget.box.bounds;
    }
    if (oldWidget.box.rotationDegrees != widget.box.rotationDegrees) {
      _currentRotation = widget.box.rotationDegrees;
    }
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
    // 1:1 speed tracking in local page coordinates
    var newLeft = _currentBounds.left + details.delta.dx;
    var newTop = _currentBounds.top + details.delta.dy;

    newLeft = newLeft.clamp(0.0, (widget.pageSize.width - _currentBounds.width).clamp(0.0, double.infinity));
    newTop = newTop.clamp(0.0, (widget.pageSize.height - _currentBounds.height).clamp(0.0, double.infinity));

    _currentBounds = Rect.fromLTWH(
      newLeft,
      newTop,
      _currentBounds.width,
      _currentBounds.height,
    );
    widget.onMoved(_currentBounds);
  }

  void _handlePanEnd(DragEndDetails details) {
    widget.onMoveEnd?.call(_currentBounds);
  }

  void _handleSideResize(DragUpdateDetails details, {required bool isRight}) {
    final maxWidth = widget.pageSize.width;
    final deltaX = details.delta.dx;
    var newWidth = _currentBounds.width + (isRight ? deltaX : -deltaX);
    newWidth = newWidth.clamp(TextBoxOverlay.minWidth, maxWidth);

    var newLeft = isRight ? _currentBounds.left : _currentBounds.right - newWidth;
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

    final minH = math.max(widget.box.fontSize * 2.5, 60.0);
    final newHeight = math.max(layout.totalHeight, minH).clamp(minH, widget.pageSize.height);
    _currentBounds = Rect.fromLTWH(newLeft, _currentBounds.top, newWidth, newHeight);
    widget.onResized(_currentBounds);
  }

  void _handleRotateUpdate(DragUpdateDetails details) {
    if (widget.onRotated == null) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      final boxCenterGlobal = renderBox.localToGlobal(
        Offset(
          TextBoxOverlay.handleMargin + _currentBounds.width / 2,
          TextBoxOverlay.handleMargin + _currentBounds.height / 2,
        ),
      );
      final touchGlobal = details.globalPosition;
      final dx = touchGlobal.dx - boxCenterGlobal.dx;
      final dy = touchGlobal.dy - boxCenterGlobal.dy;

      // Top vector (0, -1) corresponds to 0 degrees
      var deg = (math.atan2(dy, dx) * 180.0 / math.pi) + 90.0;
      if (deg < 0) deg += 360.0;
      deg = deg % 360.0;

      // Snap to 0, 45, 90, 135, 180, 225, 270, 315 if within 5 degrees
      final snapAngles = [0.0, 45.0, 90.0, 135.0, 180.0, 225.0, 270.0, 315.0];
      for (final snap in snapAngles) {
        final diff = (deg - snap).abs();
        if (diff < 5.0 || (snap == 0.0 && (360.0 - deg) < 5.0)) {
          deg = snap;
          HapticFeedback.selectionClick();
          break;
        }
      }

      _currentRotation = deg;
      widget.onRotated!(_currentRotation);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final bounds = _currentBounds;

    final textStyle = TextStyle(
      fontFamily: 'Arimo',
      fontSize: widget.box.fontSize,
      color: Color(widget.box.colorValue),
      fontWeight: widget.box.isBold ? FontWeight.bold : FontWeight.normal,
      fontStyle: widget.box.isItalic ? FontStyle.italic : FontStyle.normal,
      height: 1.25,
    );

    return Positioned(
      left: bounds.left - TextBoxOverlay.handleMargin,
      top: bounds.top - TextBoxOverlay.handleMargin,
      width: bounds.width + 2 * TextBoxOverlay.handleMargin,
      height: bounds.height + 2 * TextBoxOverlay.handleMargin,
      child: RepaintBoundary(
        child: Transform.rotate(
          angle: _currentRotation * math.pi / 180.0,
          alignment: Alignment.center,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Body & drag gesture area
              Positioned(
                left: TextBoxOverlay.handleMargin,
                top: TextBoxOverlay.handleMargin,
                width: bounds.width,
                height: bounds.height,
                child: GestureDetector(
                  onTap: widget.onTap,
                  onPanUpdate: widget.isSelected ? _handlePanUpdate : null,
                  onPanEnd: widget.isSelected ? _handlePanEnd : null,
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
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              filled: false,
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
              ),

              if (widget.isSelected && !widget.isEditing) ...[
                // 1. Left side resize handle (hit area >= 48dp horizontal)
                Positioned(
                  left: TextBoxOverlay.handleMargin - 24,
                  top: TextBoxOverlay.handleMargin + bounds.height / 2 - 16,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onPanUpdate: (d) => _handleSideResize(d, isRight: false),
                    onPanEnd: (d) => widget.onResizeEnd?.call(widget.box.bounds),
                    child: Container(
                      width: TextBoxOverlay.touchTarget,
                      height: 32,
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

                // 2. Right side resize handle (hit area >= 48dp horizontal)
                Positioned(
                  left: TextBoxOverlay.handleMargin + bounds.width - 24,
                  top: TextBoxOverlay.handleMargin + bounds.height / 2 - 16,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onPanUpdate: (d) => _handleSideResize(d, isRight: true),
                    onPanEnd: (d) => widget.onResizeEnd?.call(widget.box.bounds),
                    child: Container(
                      width: TextBoxOverlay.touchTarget,
                      height: 32,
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

                // 3. Rotate stem line
                Positioned(
                  top: TextBoxOverlay.handleMargin - 16,
                  left: TextBoxOverlay.handleMargin + bounds.width / 2 - 0.75,
                  width: 1.5,
                  height: 16,
                  child: Container(color: tokens.primaryBlue),
                ),

                // 4. Rotate button handle (top-center, >= 48dp hit area)
                Positioned(
                  top: TextBoxOverlay.handleMargin - 40,
                  left: TextBoxOverlay.handleMargin + bounds.width / 2 - 24,
                  child: GestureDetector(
                    key: const Key('text_box_rotate_handle'),
                    behavior: HitTestBehavior.opaque,
                    onPanUpdate: _handleRotateUpdate,
                    onPanEnd: (d) => widget.onRotateEnd?.call(_currentRotation),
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

                // 5. Live degree pill badge above rotate button
                Positioned(
                  top: TextBoxOverlay.handleMargin - 66,
                  left: TextBoxOverlay.handleMargin + bounds.width / 2 - 36,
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
                        '${_currentRotation.round()}°',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                // 6. Dedicated Move icon handle (top-left, >= 48dp hit area)
                Positioned(
                  left: TextBoxOverlay.handleMargin - 24,
                  top: TextBoxOverlay.handleMargin - 24,
                  child: GestureDetector(
                    key: const Key('text_box_move_handle'),
                    behavior: HitTestBehavior.opaque,
                    onPanUpdate: _handlePanUpdate,
                    onPanEnd: _handlePanEnd,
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

                // 7. Delete button (top-right, >= 48dp hit area, on top of stack)
                Positioned(
                  left: TextBoxOverlay.handleMargin + bounds.width - 24,
                  top: TextBoxOverlay.handleMargin - 24,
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
              ],
            ],
          ),
        ),
      ),
    );
  }
}
