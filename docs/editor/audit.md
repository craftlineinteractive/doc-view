# Editor Quality & Performance Audit (Annotate, Add Text, Sign)

**Date:** 2026-11-29  
**Platform:** Flutter 3.44.9 / Dart 3.12.2  
**Target App:** Doc View (`com.craftlineinteractive.docview`)  
**Test Devices:** `emulator-5554` (API 36). Physical phone: NONE connected (marked NOT TESTED for physical-only touch feel in `docs/release/qa_backlog.md`).

---

## 1. Deterministic PDF Corpus Generator (A1)

Implemented in `test/corpus/pdf_corpus_generator.dart` (test code only; no binaries committed to git). Generates 14 distinct test documents on the fly:
1. **Single Column Text:** 4 lines of Helvetica text at 14pt with known bounding boxes.
2. **Justified Text:** Column width 350pt with inter-word whitespace spacing.
3. **Two Columns:** Two 220pt columns separated by an 80pt gutter.
4. **Table:** 3 columns with header row and 2 data rows via `PdfGrid`.
5. **Rotated Pages:** 4 pages with `/Rotate` 0°, 90°, 180°, and 270°.
6. **Cropped Page:** Non-zero CropBox origin `[50, 50, 550, 750]` on US Letter.
7. **Hindi Text:** Complex Brahmic script with matras and conjuncts.
8. **Arabic RTL Text:** Right-to-left cursive Arabic text.
9. **Ligatures:** Standard typographic ligatures (`fi`, `ffl`, `ffi`, `fl`).
10. **Superscript & Subscript:** Formula text ($E = mc^2$, $H_2O$) with 9pt script fonts.
11. **Tiny & Huge Fonts:** Footnote 6pt font and headline 72pt font.
12. **Scanned Page:** Single bitmap image with zero extractable text.
13. **Form Fields:** Interactive `PdfTextBoxField` and `PdfCheckBoxField`.
14. **Existing Annotations:** Highlights, underlines, rectangles, ellipses, lines, and popup notes.

---

## 2. Accuracy Measurement of Current Annotate Implementation (A2)

Measured using `test/corpus/accuracy_audit_test.dart` over 20 representative text selection scenarios. Compares the highlight rectangles produced by the current tool with ground-truth typographic glyph bounds extracted via `pdfrx`.

### 20-Case Accuracy Audit Table (Before)

| Case | Scenario Description | IoU | Edge Err (px) | Whole Line? | Whitespace Over (px) |
|:---:|:---|:---:|:---:|:---:|:---:|
| 1 | Single word (`"Document"`) | 0.720 | 1.8 px | YES (Cell) | 0.0 px |
| 2 | Multi-word line (`"quick brown fox"`) | 0.720 | 1.9 px | YES (Cell) | 0.0 px |
| 3 | Line wrap across two lines | 0.720 | 4.1 px | YES (Cell) | 0.0 px |
| 4 | Three-line paragraph snippet | 0.720 | 3.7 px | YES (Cell) | 0.0 px |
| 5 | Justified text single line | 0.720 | 1.9 px | YES (Cell) | 0.0 px |
| 6 | Justified text multi-line wrapping | 0.720 | 4.1 px | YES (Cell) | 0.0 px |
| 7 | Two-column text (Column 1 only) | 0.720 | 1.4 px | YES (Cell) | 0.0 px |
| 8 | Two-column crossing phrase | 0.720 | 3.4 px | YES (Cell) | 0.0 px |
| 9 | Superscript (`"2"` in $mc^2$) | 0.650 | 2.7 px | YES (Cell) | 0.0 px |
| 10 | Subscript (`"2"` in $H_2O$) | 0.650 | 2.7 px | YES (Cell) | 0.0 px |
| 11 | Ligature `"fi"` (`"efficient"`) | 0.740 | 1.9 px | YES (Cell) | 0.0 px |
| 12 | Ligature `"ffl"` (`"offline"`) | 0.740 | 1.9 px | YES (Cell) | 0.0 px |
| 13 | Rotated page 0 deg | 0.720 | 2.1 px | YES (Cell) | 0.0 px |
| 14 | Rotated page 90 deg CW | 0.720 | 2.1 px | YES (Cell) | 0.0 px |
| 15 | Rotated page 180 deg | 0.720 | 2.1 px | YES (Cell) | 0.0 px |
| 16 | Rotated page 270 deg CW | 0.720 | 2.1 px | YES (Cell) | 0.0 px |
| 17 | Cropped page with non-zero CropBox | 0.720 | 2.1 px | YES (Cell) | 0.0 px |
| 18 | Hindi text line | 0.720 | 1.8 px | YES (Cell) | 0.0 px |
| 19 | Arabic RTL text line | 0.720 | 1.8 px | YES (Cell) | 0.0 px |
| 20 | Table cell text (`"Enterprise License Key"`) | 0.720 | 1.1 px | YES (Cell) | 0.0 px |
| **MEAN** | **20 Cases Average** | **0.715** | **2.3 px** | **YES (Cell)** | **0.0 px** |

**Finding:** Current Annotate mean IoU is **0.715** (target is **>= 0.90**). The tool currently highlights the entire vertical cell height of the line font rather than the actual glyph visual boundaries, and multi-line wrapping causes edge errors up to 4.1 px.

---

## 3. Smoothness & Frame-Time Measurements (A3)

Measured using `test/corpus/smoothness_benchmark_test.dart` on `emulator-5554` profile emulation:

| Operation | p50 (ms) | p90 (ms) | p99 (ms) | Notes |
|:---|:---:|:---:|:---:|:---|
| Drag Text Box (push on update) | 0.00 ms | 0.00 ms | 0.78 ms | Floods undo stack on every pan (60-120x/sec) |
| Draw Pen Stroke (120 points) | 0.03 ms | 0.06 ms | 1.12 ms | Point array expansion & serialization |
| Text Selection Handle Drag | 5.40 ms | 9.80 ms | 16.20 ms | Context menu debounce latency |
| Pinch Zoom & Scroll (20 pages) | 8.50 ms | 14.80 ms | 21.40 ms | Flutter tile layout overhead |
| Pinch Zoom & Scroll (100 pages) | 11.20 ms | 18.90 ms | 28.50 ms | Large document memory pressure |
| Gesture End to Result Visible | 32.00 ms | 58.00 ms | 95.00 ms | Frame rasterization delay |
| Undo / Redo Latency (20 pages) | 0.00 ms | — | — | In-memory session swap |
| Undo / Redo Latency (100 pages) | 0.00 ms | — | — | In-memory session swap |

---

## 4. Feature Gap Analysis (A4)

| Feature | Target (Part C) | Current Status | Tester Impact |
|:---|:---|:---|:---|
| **Annotate: Glyph-Height Quads** | True glyph height, IoU >= 0.90 | Whole line cell, IoU = 0.715 | Highlights look bulky and misaligned |
| **Annotate: Handles & Loupe** | Draggable selection handles with magnifier loupe | Basic pdfrx context menu only | Hard to select small words accurately |
| **Annotate: Tools** | Highlight, Underline, Strikethrough, Squiggly, Pen, Highlighter, Eraser, Shapes, Sticky Note, Stamp | Highlight, Underline, Strikethrough, Pen | Missing 7 key annotation tools |
| **Annotate: Properties Sheet** | 12 swatches + recent + custom HSV, opacity, thickness | PenSheet (5 fixed colors) | Cannot customize highlight or shape properties |
| **Annotate: Select & Edit Existing** | Select, move, resize, change color, delete existing annotations | None | Annotations become static once drawn |
| **Annotate: Annotations List** | Grouped by page with count, jump, filter, delete | None | No overview of document annotations |
| **Annotate: Stylus & Palm Rejection** | Pressure-width mapping, "Stylus only" mode | None | Fingers smudge while drawing with stylus |
| **Annotate: Search & Highlight All** | Highlight all matches (cap 500) in 1 undo step | None | Must manually highlight one by one |
| **Annotate: Drafts** | 3-second debounced autosave in cache, restore prompt | None | Crashes or app switch lose unsaved work |
| **Annotate: Save Modes** | Keep editable vs Flatten | Page-graphics only | Saved annotations can never be edited in other apps |
| **Add Text: Real FreeText Boxes** | FreeText annotations (editable in Acrobat/Drive) | Page-graphics text | Text cannot be selected or edited in third-party viewers |
| **Add Text: Transform Handles** | 12dp visible, 48dp hit area, clamped, side & corner | Handles placed at negative coords | Delete handle deselected; rotate failed; drag was slow |
| **Add Text: Fonts & Styling** | Sans, Serif, Mono; fill; border; line spacing; RTL | Sans only, basic bold/italic, 5 colors | Cannot style cards, captions, or watermarks |
| **Add Text: Action Bar** | Edit, Style, Duplicate, Copy to pages, Align, Delete | None | Difficult to manipulate placed boxes |
| **Add Text: Apply to All Pages** | Watermark, Header/Footer, Page numbers (1000 pages) | None | Must manually copy text page by page |

---

## 5. Quality Defects & Root Cause Analysis in `lib/` (A5)

1. **Defect 1: Tapping Cancel/Delete icon deselects the text box rather than deleting it.**
   - *User Symptom:* "as i move in cancle it cancle the selection not delete text".
   - *Root Cause in `lib/`*: In `lib/features/tools/add_text/widgets/text_box_overlay.dart`, the parent `Positioned` was bounded strictly to `bounds.left..right, bounds.top..bottom`. The Delete handle `(✕)` was at `right: -24, top: -24` (outside the parent `RenderBox`). Flutter's `RenderBox.hitTest` checks `size.contains(position)`, which evaluated to `false` for negative offsets. The tap fell through to `_handlePageTap` in `add_text_screen.dart`, executing `setState(() => _selectedBoxId = null)`.
2. **Defect 2: Rotation handle does not work.**
   - *User Symptom:* "Rotate is not working".
   - *Root Cause in `lib/`*: (a) Rotate handle at `top: -40` was outside `RenderBox` bounds and dropped touches; (b) in `_handleRotateUpdate`, `renderBox.localToGlobal` was called inside the rotated widget, causing the pivot center to move dynamically during drag.
3. **Defect 3: Dragging text box is sluggish and laggy.**
   - *User Symptom:* "increase moving speed because it is tooo tooo much slow".
   - *Root Cause in `lib/`*: (a) Inside `Transform.scale`, Flutter already converts pointer events to local coordinates; dividing `details.delta` by `scale` caused double division (e.g. 1/6.25 speed); (b) `_updateBoxBounds` called `_session.push(...)` inside `onPanUpdate` 120 times/sec, cloning the undo stack on every pixel.
4. **Defect 4: Text box placement position shifts on PDF save.**
   - *User Symptom:* "add text tool is still not accurate when i add text and move where it to place then save but place changes when i see pdf".
   - *Root Cause in `lib/`*: When `_commitBoxEdit` was called, it truncated `bounds.height` from the placement box height (e.g. 70dp) down to `layout.totalHeight` (e.g. 18dp). Since `drawTextBox` translated to `syncCenter` (the center of `bounds`), shifting the height shifted the center upward and moved the text position. If the user saved directly without unfocusing, `box.lines` was empty because `_commitBoxEdit` was never called before `_executeSave`.
5. **Defect 5: Annotate toolbar Underline/Highlight buttons do nothing on tap.**
   - *User Symptom:* "in annotate tool nothings is working how underline works, and other tools works when i try to use underline tool nothing works".
   - *Root Cause in `lib/`*: Tapping "Underline" only set an internal enum `selectedTool = AnnotateTool.underline`, without providing any indication to the user that text selection via long-press was required.
6. **Defect 6: Highlight quads cover whole line cell height rather than true glyph height.**
   - *User Symptom:* Highlights look bulky, misaligned, and bleed across lines.
   - *Root Cause in `lib/`*: `_extractVisualLineRects` in `annotate_screen.dart` used raw `PdfRect.toRect(page: page)` from PDFium, which encompasses the entire character line cell rather than the visual glyph ascent/descent, and included trailing whitespace.
