import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/doc_view_tokens.dart';
import '../../../../data/models/placed_signature.dart';

/// Draggable, rotatable, and resizable bounding box representing a placed vector signature on a PDF page.
class PlacedSignatureBox extends StatelessWidget {
  const PlacedSignatureBox({
    required this.signature,
    required this.isSelected,
    required this.pageSize,
    required this.onTap,
    required this.onMoved,
    required this.onResized,
    required this.onDeleted,
    required this.onApplied,
    this.onRotated,
    this.onDuplicate,
    this.scale = 1.0,
    super.key,
  });

  final PlacedSignature signature;
  final bool isSelected;
  final Size pageSize;
  final double scale;
  final VoidCallback onTap;
  final ValueChanged<Rect> onMoved;
  final ValueChanged<Rect> onResized;
  final VoidCallback onDeleted;
  final VoidCallback onApplied;
  final ValueChanged<double>? onRotated;
  final VoidCallback? onDuplicate;

  static const double minWidth = 60.0;
  static const double minHeight = 20.0;
  static const double handleSize = 22.0;
  static const double handleMargin = 80.0;

  void _handlePanUpdate(DragUpdateDetails details) {
    // 1:1 speed tracking
    var newLeft = signature.bounds.left + details.delta.dx;
    var newTop = signature.bounds.top + details.delta.dy;

    // Clamp within page visual bounds
    newLeft = newLeft.clamp(
      0.0,
      (pageSize.width - signature.bounds.width).clamp(0.0, double.infinity),
    );
    newTop = newTop.clamp(
      0.0,
      (pageSize.height - signature.bounds.height).clamp(0.0, double.infinity),
    );

    final newRect = Rect.fromLTWH(
      newLeft,
      newTop,
      signature.bounds.width,
      signature.bounds.height,
    );
    onMoved(newRect);
  }

  void _handleResize(
    DragUpdateDetails details, {
    required bool isRight,
    required bool isBottom,
  }) {
    final maxWidth = pageSize.width * 0.9;
    final aspect = signature.bounds.width / signature.bounds.height;
    final deltaX = details.delta.dx;

    var newWidth = signature.bounds.width + (isRight ? deltaX : -deltaX);
    newWidth = newWidth.clamp(minWidth, maxWidth);
    var newHeight = newWidth / aspect;

    if (newHeight < minHeight) {
      newHeight = minHeight;
      newWidth = newHeight * aspect;
    }

    var newLeft = isRight
        ? signature.bounds.left
        : signature.bounds.right - newWidth;
    var newTop = isBottom
        ? signature.bounds.top
        : signature.bounds.bottom - newHeight;

    newLeft = newLeft.clamp(0.0, pageSize.width - newWidth);
    newTop = newTop.clamp(0.0, pageSize.height - newHeight);

    final newRect = Rect.fromLTWH(newLeft, newTop, newWidth, newHeight);
    onResized(newRect);
  }

  void _handleRotateUpdate(BuildContext context, DragUpdateDetails details) {
    if (onRotated == null) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox != null) {
      final centerGlobal = renderBox.localToGlobal(
        Offset(
          PlacedSignatureBox.handleMargin + signature.bounds.width / 2,
          PlacedSignatureBox.handleMargin + signature.bounds.height / 2,
        ),
      );
      final touchGlobal = details.globalPosition;
      final dx = touchGlobal.dx - centerGlobal.dx;
      final dy = touchGlobal.dy - centerGlobal.dy;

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

      onRotated!(deg);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final bounds = signature.bounds;
    final hasRoomBelow =
        bounds.bottom + PlacedSignatureBox.handleMargin <= pageSize.height;

    return Positioned(
      left: bounds.left - PlacedSignatureBox.handleMargin,
      top: bounds.top - PlacedSignatureBox.handleMargin,
      width: bounds.width + 2 * PlacedSignatureBox.handleMargin,
      height: bounds.height + 2 * PlacedSignatureBox.handleMargin,
      child: RepaintBoundary(
        child: Transform.rotate(
          angle: signature.rotationDegrees * math.pi / 180.0,
          alignment: Alignment.center,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Content and drag area
              Positioned(
                left: PlacedSignatureBox.handleMargin,
                top: PlacedSignatureBox.handleMargin,
                width: bounds.width,
                height: bounds.height,
                child: GestureDetector(
                  onTap: onTap,
                  onPanUpdate: isSelected ? _handlePanUpdate : null,
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? tokens.primaryBlue.withValues(alpha: 0.08)
                          : Colors.transparent,
                      border: Border.all(
                        color: isSelected
                            ? tokens.primaryBlue
                            : Colors.transparent,
                        width: isSelected ? 1.5 : 0.0,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: CustomPaint(
                      size: Size(bounds.width, bounds.height),
                      painter: _VectorSignatureWidgetPainter(
                        strokes: signature.normalizedStrokes,
                        color: Color(signature.colorValue),
                        strokeWidth: signature.strokeWidth,
                      ),
                    ),
                  ),
                ),
              ),

              // Floating controls & handles when selected
              if (isSelected) ...[
                // Action bar (Move, Rotate 90°, Duplicate, Delete, Apply). It sits below
                // the signature, clear of the rotate handle, or above that handle when
                // there is no room left on the page. The scale undoes the page zoom so
                // the buttons keep a size that a finger can hit.
                Positioned(
                  top: hasRoomBelow
                      ? PlacedSignatureBox.handleMargin + bounds.height + 14
                      : 0,
                  left: 0,
                  right: 0,
                  child: Transform.scale(
                    scale: (1 / scale).clamp(1.0, hasRoomBelow ? 1.7 : 1.1),
                    alignment: Alignment.topCenter,
                    child: Center(
                      child: Material(
                        color: tokens.surface,
                        elevation: 4,
                        borderRadius: BorderRadius.circular(16),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Move handle icon
                            GestureDetector(
                              key: const Key('placed_sig_move_handle'),
                              behavior: HitTestBehavior.opaque,
                              onPanUpdate: _handlePanUpdate,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                child: Icon(
                                  Icons.open_with,
                                  size: 18,
                                  color: tokens.textSecondary,
                                ),
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 18,
                              color: tokens.hairline,
                            ),
                            // Quick Rotate +90°
                            if (onRotated != null) ...[
                              InkWell(
                                key: const Key('placed_sig_rotate_90'),
                                onTap: () {
                                  final nextDeg =
                                      (signature.rotationDegrees + 90.0) %
                                      360.0;
                                  onRotated!(nextDeg);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  child: Icon(
                                    Icons.rotate_90_degrees_cw_outlined,
                                    size: 18,
                                    color: tokens.primaryBlue,
                                  ),
                                ),
                              ),
                              Container(
                                width: 1,
                                height: 18,
                                color: tokens.hairline,
                              ),
                            ],
                            // Duplicate button
                            if (onDuplicate != null) ...[
                              InkWell(
                                key: const Key('placed_sig_duplicate'),
                                onTap: onDuplicate,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  child: Icon(
                                    Icons.content_copy_outlined,
                                    size: 18,
                                    color: tokens.textPrimary,
                                  ),
                                ),
                              ),
                              Container(
                                width: 1,
                                height: 18,
                                color: tokens.hairline,
                              ),
                            ],
                            // Delete button
                            InkWell(
                              key: const Key('placed_sig_delete'),
                              onTap: onDeleted,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                child: Icon(
                                  Icons.delete_outline,
                                  size: 18,
                                  color: tokens.error,
                                ),
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 18,
                              color: tokens.hairline,
                            ),
                            // Apply button
                            InkWell(
                              key: const Key('placed_sig_apply'),
                              borderRadius: const BorderRadius.horizontal(
                                right: Radius.circular(16),
                              ),
                              onTap: onApplied,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                child: Icon(
                                  Icons.check,
                                  size: 18,
                                  color: tokens.primaryBlue,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Rotate stem line
                Positioned(
                  top: PlacedSignatureBox.handleMargin - 16,
                  left:
                      PlacedSignatureBox.handleMargin + bounds.width / 2 - 0.75,
                  width: 1.5,
                  height: 16,
                  child: Container(color: tokens.primaryBlue),
                ),

                // Rotate handle button (top-center, >= 48dp hit area)
                Positioned(
                  top: PlacedSignatureBox.handleMargin - 40,
                  left: PlacedSignatureBox.handleMargin + bounds.width / 2 - 24,
                  child: GestureDetector(
                    key: const Key('placed_sig_rotate_handle'),
                    behavior: HitTestBehavior.opaque,
                    onPanUpdate: (d) => _handleRotateUpdate(context, d),
                    child: Container(
                      width: 48,
                      height: 48,
                      alignment: Alignment.center,
                      child: Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(
                          color: tokens.surface,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: tokens.primaryBlue,
                            width: 2,
                          ),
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

                // Live degree pill badge beside the rotate button
                Positioned(
                  top: PlacedSignatureBox.handleMargin - 26,
                  left: PlacedSignatureBox.handleMargin + bounds.width / 2 + 18,
                  child: Center(
                    child: Container(
                      key: const Key('placed_sig_degree_badge'),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: tokens.textPrimary.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${signature.rotationDegrees.round()}°',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                // 4 Corner resize handles (min 48dp touch target)
                // Top-Left
                Positioned(
                  left: PlacedSignatureBox.handleMargin - handleSize / 2,
                  top: PlacedSignatureBox.handleMargin - handleSize / 2,
                  child: _ResizeHandle(
                    onPanUpdate: (d) =>
                        _handleResize(d, isRight: false, isBottom: false),
                  ),
                ),
                // Top-Right
                Positioned(
                  left:
                      PlacedSignatureBox.handleMargin +
                      bounds.width -
                      handleSize / 2,
                  top: PlacedSignatureBox.handleMargin - handleSize / 2,
                  child: _ResizeHandle(
                    onPanUpdate: (d) =>
                        _handleResize(d, isRight: true, isBottom: false),
                  ),
                ),
                // Bottom-Left
                Positioned(
                  left: PlacedSignatureBox.handleMargin - handleSize / 2,
                  top:
                      PlacedSignatureBox.handleMargin +
                      bounds.height -
                      handleSize / 2,
                  child: _ResizeHandle(
                    onPanUpdate: (d) =>
                        _handleResize(d, isRight: false, isBottom: true),
                  ),
                ),
                // Bottom-Right
                Positioned(
                  left:
                      PlacedSignatureBox.handleMargin +
                      bounds.width -
                      handleSize / 2,
                  top:
                      PlacedSignatureBox.handleMargin +
                      bounds.height -
                      handleSize / 2,
                  child: _ResizeHandle(
                    onPanUpdate: (d) =>
                        _handleResize(d, isRight: true, isBottom: true),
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

class _VectorSignatureWidgetPainter extends CustomPainter {
  final List<List<Offset>> strokes;
  final Color color;
  final double strokeWidth;

  const _VectorSignatureWidgetPainter({
    required this.strokes,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    for (final s in strokes) {
      if (s.isEmpty) continue;
      if (s.length == 1) {
        canvas.drawCircle(
          Offset(s.first.dx * size.width, s.first.dy * size.height),
          strokeWidth / 2,
          dotPaint,
        );
      } else {
        final path = Path()
          ..moveTo(s.first.dx * size.width, s.first.dy * size.height);
        for (var i = 1; i < s.length; i++) {
          path.lineTo(s[i].dx * size.width, s[i].dy * size.height);
        }
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _VectorSignatureWidgetPainter oldDelegate) =>
      oldDelegate.strokes != strokes ||
      oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth;
}

class _ResizeHandle extends StatelessWidget {
  const _ResizeHandle({required this.onPanUpdate});

  final GestureDragUpdateCallback onPanUpdate;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return GestureDetector(
      onPanUpdate: onPanUpdate,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: PlacedSignatureBox.handleSize,
        height: PlacedSignatureBox.handleSize,
        decoration: BoxDecoration(
          color: tokens.surface,
          shape: BoxShape.circle,
          border: Border.all(color: tokens.primaryBlue, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
      ),
    );
  }
}
