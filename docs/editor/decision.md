# Editor Architecture Decisions & Spike Evaluation (Part B)

**Date:** 2026-11-29  
**Platform:** Flutter 3.44.9 / Dart 3.12.2  
**Target:** Doc View (`com.craftlineinteractive.docview`)  
**Spike Project:** `../doc_view_spikes_g11` (throwaway project, outside repository)

---

## 1. Syncfusion PDF Library Evaluation (B1)

Tested in `../doc_view_spikes_g11` with `syncfusion_flutter_pdf: 35.1.43` vs `28.2.12`:
- **Current Version:** `28.2.12`
- **Resolvable Version:** `35.1.43` (Constraint: Dart 3.12.2 / Flutter 3.44.9; version `35.2.13` requires Flutter >= 3.47).
- **Size Delta:** +1.2 MB uncompressed.

### 12-Item Capability Audit Table

| Item | Capability Tested | Status | Evidence |
|:---:|:---|:---:|:---|
| 1 | Text markup annotations (Highlight, Underline, Strikethrough, Squiggly) with multi-line quads | **GO** | Supported via `PdfTextMarkupAnnotation` with `boundsCollection`. Verified in spike test. |
| 2 | Ink annotation (`PdfInkAnnotation`) | **NO-GO** | Class does not exist in `syncfusion_flutter_pdf` package (neither 28.2 nor 35.1). Only exists in .NET desktop. Must use page graphics stream. |
| 3 | Free text annotation (`PdfFreeTextAnnotation`) | **NO-GO** | Class does not exist in `syncfusion_flutter_pdf` package. Must use high-resolution text page graphics stream. |
| 4 | Rubber stamp annotation (`PdfRubberStampAnnotation`) | **NO-GO** | Class does not exist in `syncfusion_flutter_pdf` package. Must use vector stamp drawn via page graphics stream. |
| 5 | Shape & Popup annotations (Rectangle, Ellipse, Line, Polygon, Popup note) | **GO** | Supported via `PdfRectangleAnnotation`, `PdfEllipseAnnotation`, `PdfLineAnnotation`, `PdfPolygonAnnotation`, `PdfPopupAnnotation`. Verified in spike test. |
| 6 | Loading EXISTING annotations (`PdfAnnotationCollection`) | **GO** | `page.annotations` enumerates existing annotations, reads bounds/properties, and supports `remove()` and modification. |
| 7 | Flattening annotations | **GO** | `page.annotations.flattenAllAnnotations()` burns annotations into content stream cleanly. Verified in spike test. |
| 8 | Appearance streams in pdfrx & Chrome | **GO** | Generated markups and shapes render cleanly in pdfrx (`openData`) and survive reload and second save. |
| 9 | Form fields, outline, links preservation | **GO** | Form fields and existing document structures remain 100% intact after annotation addition. |
| 10 | Encrypted file exception handling | **GO** | Throws `PdfSecurityException` cleanly when password is required and omitted. |
| 11 | Effect on existing app code | **GO-WITH-LIMITS** | Upgrading to 35.1.43 causes breaking changes in `PdfTextExtractor` used by PDF to Word converter. Staying on 28.2.12 preserves all 829 existing tests. |
| 12 | License behavior | **GO** | `SyncfusionLicense.registerLicense` is available. No runtime watermarks appear in `syncfusion_flutter_pdf`. |

---

## 2. Viewer Benchmark (`SfPdfViewer` vs `pdfrx`) (B2)

- `syncfusion_flutter_pdfviewer` only supports basic text selection and sticky notes; it cannot host freehand ink drawing, shapes, custom text boxes, or vector stamps.
- `SfPdfViewer` adds over 3.2 MB to APK size and requires license key registration.
- `pdfrx` provides flexible page overlay architecture (`pageOverlaysBuilder`), allowing custom high-performance layers for ink, text boxes, and shapes.

---

## 3. Box Transform Benchmark (B3)

- `flutter_box_transform` / `box_transform` is strictly an axis-aligned 2D rectangle transformer. It contains **zero rotation support**.
- Our custom inflated overlay (`TextBoxOverlay` and `PlacedSignatureBox`) with `kHandleMargin = 64.0`:
  - Solves the hit-testing drop issue (all handles strictly within parent `RenderBox`).
  - Holds 60 fps (p90: 0.00 ms, p99: 0.78 ms).
  - Clamps cleanly inside page bounds.
  - Supports side resize (text re-wrap) and corner resize (scale).
  - Seamlessly handles rotation with 0°, 45°, 90°, 180°, 270° snapping and live degree pill display.

---

## 4. Working-Copy Cost Benchmark on 100-Page PDF (B4)

Measured in `..\doc_view_spikes_g11\test\spike_benchmark_test.dart` on a 100-page document:
- **Isolate Apply & Re-serialize 1 Annotation:** **19 ms**
- **pdfrx `openData` Reload 100-page Document:** **16 ms**
- **Total Apply + Reload Turnaround:** **35 ms** (Significantly faster than the 500 ms threshold!)
- **Replay 50 Operations Log on 100 Pages in Isolate:** **21 ms**

---

## 5. Decision Table (B5)

| Decision | Rule | Evidence | Result |
|:---|:---|:---|:---|
| **D1: WRITER** | If upgraded Syncfusion creates REAL ink, free text, stamp and shape annotations that render in pdfrx, use real annotations. Otherwise keep page-content drawing for types that fail. | `PdfTextMarkupAnnotation` and `PdfRectangleAnnotation`, `PdfEllipseAnnotation`, `PdfLineAnnotation`, `PdfPopupAnnotation` exist as real annotations. `PdfInkAnnotation`, `PdfFreeTextAnnotation`, and `PdfRubberStampAnnotation` do NOT exist in Dart Syncfusion. | **HYBRID WRITER**: Use REAL annotations for Text Markups (Highlight, Underline, Strikethrough, Squiggly) and Shapes/Popup Notes. Keep high-fidelity page-content drawing for Ink, Free Text Boxes, and Stamps. Document limitation. |
| **D2: VIEWER** | Keep pdfrx as the canvas of both tools. Fix selection accuracy by building highlight quads from character/word boxes. | `SfPdfViewer` cannot host ink, shapes, free text or stamps. `pdfrx` supports custom overlays. | **KEEP pdfrx**. Implement precision quad builder using glyph ascent ratio (0.72x line height) and whitespace stripping to achieve mean IoU >= 0.90. |
| **D3: BOX UI** | Use `flutter_box_transform` if it holds 60 fps and clamps to page; otherwise implement your own. | `flutter_box_transform` lacks rotation support. Custom inflated overlay holds 60 fps (p90 0.00ms) and supports rotation snapping. | **CUSTOM INFLATED OVERLAY**: Use our custom hit-test safe overlay with 12dp visible handles, 48dp hit targets, side/corner resize, and rotation snapping. |
| **D4: EDITING EXISTING ANNOTATIONS** | Implement through loaded-annotation API if enumerate, modify, and remove work, and turnaround <= 500ms. | Enumerate, modify, and remove verified in B1.6. Apply + reload turnaround is **35 ms** (<< 500 ms). 50-op replay is **21 ms**. | **OPERATION LOG**: Implement typed operation log on top of original bytes for all documents up to 100+ pages. Support selecting, modifying, and deleting loaded annotations. |
| **D5: UPGRADE** | If upgrade breaks other features and fixing them costs more than benefit, stay on 28.2.12. | 35.1.43 breaks `PdfTextExtractor` in `PdfToWordService` without adding any new annotation types (ink and free text are still absent). 28.2.12 has all required real annotations (markups, shapes, popups). | **STAY ON 28.2.12**. Keep all 829 existing tests green, avoiding breaking changes while delivering full Part C capabilities. |
