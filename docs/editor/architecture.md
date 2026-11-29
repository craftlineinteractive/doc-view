# Shared PDF Edit Engine Architecture (Part C)

**Date:** 2026-11-29  
**Status:** Approved by Decisions D1–D5  
**Scope:** Annotate (`/tools/annotate`), Add Text (`/tools/add-text`), and Sign (`/tools/sign`)

---

## 1. High-Level Architecture Overview

```mermaid
flowchart TD
    UI[Editor UI Screens: Annotate / Add Text / Sign] --> Engine[Shared PdfEditEngine]
    Engine --> OpLog[Typed Operation Log: Add / Modify / Remove]
    Engine --> Drafts[3-Second Debounced Autosave in Cache]
    Engine --> Isolate[Background Isolate Worker]
    Isolate --> Writer[Hybrid Syncfusion PDF Writer]
    Writer --> RealAnnots[Real Annotations: Markups, Shapes, Notes]
    Writer --> ContentStream[Page Content Stream: Ink, Text, Stamps]
    Writer --> Verify[Post-Save Page Count & Object Verification]
    Verify --> FileSystem[Atomic File Replacement / Register Output]
```

### Core Components
1. **`PdfEditEngine` (`lib/data/services/pdf/pdf_edit_engine.dart`):**
   - Central orchestrator managing the document's original bytes, typed operation log, undo/redo stacks, and isolate dispatch.
   - Decoupled from Flutter UI widgets to ensure isolate safety and testability.
2. **`PdfEditOperation` (`lib/data/models/pdf_edit_operation.dart`):**
   - Immutable, serializable discriminated union representing atomic editor changes:
     - `AddMarkupOperation` (Highlight, Underline, Strikethrough, Squiggly)
     - `AddStrokeOperation` (Pen, Highlighter with opacity)
     - `AddShapeOperation` (Rectangle, Ellipse, Line, Arrow)
     - `AddStickyNoteOperation` (Popup note)
     - `AddStampOperation` (Vector-drawn stamps)
     - `AddTextBoxOperation` (Multi-line text box with rotation, style, border)
     - `AddSignatureOperation` (Vector signature with rotation, scale)
     - `ModifyAnnotationOperation` (Color, bounds, rotation, style change)
     - `DeleteAnnotationOperation` (Remove existing or session item)
     - `BatchOperation` (Atomic multi-page operations like Watermark, Page Numbers, Header/Footer)
3. **`PrecisionQuadBuilder` (`lib/data/services/pdf/precision_quad_builder.dart`):**
   - Converts raw character rectangles into precision text markup quads.
   - Scales to true glyph visual height (0.72x line height) to eliminate bulky overlaps.
   - Snaps to word boundaries and trims trailing whitespace (<= 2px error).
   - Handles multi-line wraps, columns, table cells, and rotated pages (0°, 90°, 180°, 270°).
4. **`EditorDraftManager` (`lib/data/services/pdf/editor_draft_manager.dart`):**
   - Debounced autosave (3 seconds) saving only the document identity hash and operation log into app-private cache.
   - Never logs or persists raw PDF content.
   - Cleared cleanly on successful save or explicit discard.

---

## 2. In-Progress Gesture & Overlay Model

- In-progress pointer gestures (e.g. dragging a text box, drawing a pen stroke, dragging selection handles) operate entirely on local `ValueNotifier` or lightweight overlay state at 60+ fps.
- No undo stack allocations occur during `onPanUpdate`.
- A single typed `PdfEditOperation` is pushed to `PdfEditEngine` on `onPanEnd` (gesture completion).

---

## 3. Save & Verification Pipeline

1. **Atomic File Safety:**
   - Always writes output to a temporary file in the same directory (`.tmp_<timestamp>`).
   - Runs post-save verification (page count and dictionary validation).
   - Atomic rename replaces the original (when replace requested) or registers the new file with `PdfOutputService`.
2. **Flatten vs Keep Editable:**
   - "Keep annotations editable" preserves `/Annots` dictionaries for markups, shapes, and notes.
   - "Flatten" invokes `flattenAllAnnotations()` to burn all annotations permanently into the PDF content stream.
