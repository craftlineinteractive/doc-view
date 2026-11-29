# Findings: Editor Quality & Architectural Discoveries

## Baseline Metrics (Step 0)
- Flutter SDK: 3.44.9 (channel stable)
- Dart SDK: 3.12.2
- Test Suite Baseline: 829/829 passing
- Flutter Analyze Baseline: 0 issues found
- Connected Devices:
  - `emulator-5554` (API 36, Android 16)
  - Physical Phone: NONE (Physical testing marked as NOT TESTED with reason in `qa_backlog.md`)
- External Viewers on Emulator:
  - `com.android.chrome` present
  - Drive, PDF Viewer, Acrobat absent

## Root Causes Identified in Current Code
1. **Hit-Testing Drop on Handles**:
   - `TextBoxOverlay` and `PlacedSignatureBox` were using `Positioned(left: bounds.left, top: bounds.top, width: bounds.width, height: bounds.height)`.
   - Handles (Move `(-24,-24)`, Delete `(right: -24, top: -24)`, Rotate `(top: -40)`) were positioned outside parent `RenderBox` bounds.
   - Flutter's `RenderBox.hitTest` checks `size.contains(position)`. For negative coordinates, it immediately returns false and drops the touch down to the background page detector, triggering `_handlePageTap` (`_selectedBoxId = null`).
   - This caused tapping `(✕)` to deselect rather than delete ("as i move in cancle it cancle the selection not delete text") and rotate to fail entirely.
2. **Move Drag Sluggishness**:
   - Inside `Transform.scale`, pointer move events are already translated to local coordinates. Dividing `details.delta` by `scale` caused double division (1/scale^2 speed).
   - Calling `_session = _session.push(...)` inside `onPanUpdate` flooded the undo stack 60-120 times per second, triggering heavy garbage collection and frame drops.
3. **Text Markup Line Height vs Glyph Height**:
   - `_extractVisualLineRects` in `annotate_screen.dart` used `pdfRect.toRect(page: page)` from `charRects`, which encompasses the entire character line cell rather than the visual glyph ascent/descent.
   - Trailing whitespace (spaces, newlines) expanded the rect, causing whitespace over-coverage beyond 2px.
   - Multi-line text selection on rotated pages (90° / 270°) broke because `(r.top - currentLine.top)` assumed horizontal text layout.
