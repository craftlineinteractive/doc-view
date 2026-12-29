# Document Editing (1.4.0) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** People can change the content of text, CSV, Excel, Word and PowerPoint files inside Doc View, offline, without changing the layout or the original file.

**Architecture:** Pure Dart editors in `lib/data/services/edit/` take the original bytes plus an ordered list of edits and return new bytes; Office editors change only the XML part they need. A session controller holds the edit list (undo, redo, draft). Viewers show the new bytes by rendering them again in place, so the screen always shows what will be saved.

**Tech Stack:** Flutter, Riverpod, `archive ^3.6.1`, `xml ^7.0.1`, existing `offline_document_viewer` package (docx-preview, PPTXjs), existing `SpreadsheetParserService`.

**Spec:** `docs/superpowers/specs/2026-12-28-document-editing-design.md` (approved by Prince on 2026-12-28)

**Starting point:** branch `release/1.4.0` from the finished and committed 1.3.0. Class names below were read from source tree eeb311f7.

## Global Constraints

- The original file is never written. Copies are named `<name> (edited).<ext>`.
- Limits: text over 1 MB; CSV or TSV over 20,000 rows or 100 columns: no Edit button action, show `editUnavailableTooLarge`.
- View-only: doc, xls, ppt, rtf, odt, ods, odp, password-protected files.
- Editable: txt, md, log, csv, tsv, xlsx, xlsm, docx, docm, pptx, pptm. PDF gets only a menu of existing tools.
- Every ZIP entry that an edit does not need keeps identical uncompressed bytes and its position. Allowed extra changes: `xl/workbook.xml` (recalculation flag) and `xl/calcChain.xml`.
- Never save through the `excel` package.
- All visible text goes through l10n in every `lib/l10n/*.arb`, including `en_XA`; `test/l10n` must stay green.
- The first save of a session counts as one tool use (`ToolQuotaGuard`); later saves of that session do not.
- No new package in the app's `dependencies` except `xml: ^7.0.1` (already locked as an override).
- No push, no upload, no change to `main`. Commit each task after its tests pass. Run only the affected tests per task; the whole suite runs once in Task 11.

## Review Focus

1. A Latin-1 or Windows-1252 text file: characters such as é must survive (the viewer decodes leniently, an editor must not). Pinned in Task 2.
2. A Word paragraph with a link, page field or footnote next to normal text: normal text is editable, the rest survives. Pinned in Task 5.
3. An Excel cell that holds the master of a shared or array formula: refused, not corrupted. Pinned in Task 4.
4. A slide deck whose slides were reordered: the right slide is changed. Pinned in Task 7.
5. The quota runs out, the disk is full or Android closes the app before Save: edits are not lost. Pinned in Tasks 1 and 8.

## File Structure

| File | Responsibility |
| --- | --- |
| `lib/data/models/document_edit.dart` | Edit types, JSON |
| `lib/data/services/edit/document_editor.dart` | `DocumentEditor` interface, `editorFor` |
| `lib/data/services/edit/edit_draft_store.dart` | Drafts on disk |
| `lib/data/services/edit/edited_copy_service.dart` | Save, verify, register |
| `lib/data/services/edit/text_codec.dart` | Encoding, line endings |
| `lib/data/services/edit/delimited_editor.dart` | CSV, TSV |
| `lib/data/services/edit/ooxml_package.dart` | ZIP parts |
| `lib/data/services/edit/xlsx_editor.dart`, `formula_engine.dart` | Excel |
| `lib/data/services/edit/paragraph_editor.dart` | Word and PowerPoint text |
| `lib/features/viewer/edit/edit_session_controller.dart` | Edits, undo, redo, save state |
| `lib/features/viewer/edit/edit_top_bar.dart`, `paragraph_panel.dart`, `cell_panel.dart`, `styled_text_controller.dart` | Edit UI |

---

### Task 1: Edit model, drafts and saving

**Files:** Create `document_edit.dart`, `document_editor.dart`, `edit_draft_store.dart`, `edited_copy_service.dart`; modify `lib/data/services/pdf/pdf_output_service.dart`, `lib/features/providers/providers.dart`, `pubspec.yaml`. Test `test/services/edit/edit_core_test.dart`.

**Interfaces:**
- Consumes: `PdfOutputService.uniqueFileWithExtension`, `registerConvertedFile`, `EditorDraftManager.computeDocumentIdentity`.
- Produces:

```dart
class StyledRun { const StyledRun(this.text, {this.bold = false, this.italic = false, this.underline = false}); }
sealed class DocumentEdit { Map<String, Object?> toJson(); static DocumentEdit fromJson(Map<String, Object?> json); }
class ReplaceText extends DocumentEdit { final String text; }                    // txt, md, log
class SetCell extends DocumentEdit { final int sheet, row, column; final String input; }
class InsertRow extends DocumentEdit { final int sheet, row; }                   // xlsx: only row == rowCount
class DeleteRow extends DocumentEdit { final int row; }                          // csv, tsv
class ClearRow extends DocumentEdit { final int sheet, row; }                    // xlsx
class SetParagraph extends DocumentEdit { final String id; final List<StyledRun> runs; }

class EditRefused implements Exception { final EditRefusal reason; }
enum EditRefusal { locked, mismatch, tooLarge, protected, damaged }

abstract interface class DocumentEditor {
  bool get isSigned;                                  // Office digital signature
  Uint8List apply(List<DocumentEdit> edits);          // always from the original bytes
  void verify(Uint8List saved, List<DocumentEdit> edits); // throws EditRefused(damaged)
}
DocumentEditor? editorFor(String extension, Uint8List bytes); // null = view-only

class EditDraftStore { EditDraftStore({Directory? root});
  Future<void> save(String path, List<DocumentEdit> edits); Future<List<DocumentEdit>?> load(String path); Future<void> delete(String path); }

class SavedCopy { final DocFile file; final String? publicPath; }
class EditedCopyService { Future<SavedCopy> save({required DocFile original, required DocumentEditor editor,
  required List<DocumentEdit> edits, SavedCopy? previous}); }
```

- [ ] **Step 1: Write failing tests**
  - `edits survive a JSON round trip`: one of each type, including `StyledRun('नमस्ते', bold: true)`.
  - `save leaves the original bytes unchanged and names the copy "Report (edited).docx"`.
  - `a second save with previous updates the same file and the same public file` (file count in both folders stays 1).
  - `a failed verify deletes the new file and rethrows`; `a failed second save keeps the previous copy byte-identical`.
  - `draft can be loaded by a new store instance`; `draft is null after the original file changed`; `a broken draft file gives null`.
- [ ] **Step 2:** `flutter test test/services/edit/edit_core_test.dart`. Expected: FAIL, files missing.
- [ ] **Step 3: Implement.** Write to `<target>.tmp` in the same folder, flush, read back, `verify`, then rename. Drafts go to `getApplicationSupportDirectory()/document_edit_drafts` (not the cache, which Android may clear). Add `void Function(String path)? onPublicCopy` to `registerConvertedFile` and pass the public path back; on a later save, overwrite only that public path. Move `xml: ^7.0.1` into `dependencies`. Add `editedCopyServiceProvider` and `editDraftStoreProvider`. Run `apply` in `Isolate.run`.
- [ ] **Step 4:** Same command. Expected: PASS.
- [ ] **Step 5:** Commit `feat(edit): add edit model, drafts and safe copies`.

### Task 2: Text files

**Files:** Create `text_codec.dart`; modify `lib/features/viewer/txt_viewer_screen.dart` (`decodeTextBytes` uses the codec). Test `test/services/edit/text_codec_test.dart`.

**Interfaces:** Produces

```dart
enum TextEncodingKind { utf8, utf8Bom, utf16le, utf16be, windows1252 }
class DecodedText { final String text; final TextEncodingKind encoding; final String lineEnding; } // text always uses \n
DecodedText decodeText(List<int> bytes);
({Uint8List bytes, bool switchedToUtf8}) encodeText(String text, TextEncodingKind encoding, String lineEnding);
class TextFileEditor implements DocumentEditor
```

- [ ] **Step 1: Write failing tests**
  - Round trip without changes is byte-identical for: UTF-8, UTF-8 with BOM, UTF-16 LE and BE, Windows-1252 bytes `[0x63,0x61,0x66,0xE9]` ("café"), CRLF, LF, no final newline, empty file.
  - Mixed line endings: unchanged lines keep their own ending; new lines use the most frequent one.
  - Adding `नमस्ते` to the Windows-1252 file returns `switchedToUtf8 == true` and a UTF-8 BOM.
  - 1,048,577 bytes: `editorFor('txt', bytes)` throws `EditRefused(tooLarge)`.
- [ ] **Step 2:** Run the test. Expected: FAIL.
- [ ] **Step 3: Implement.** Strict UTF-8 first, then Windows-1252. For line endings keep a list per original line and match old to new lines by common prefix and suffix.
- [ ] **Step 4:** Run it with `test/features/txt_viewer_test.dart`. Expected: PASS.
- [ ] **Step 5:** Commit `feat(edit): edit text files without changing their encoding`.

### Task 3: CSV and TSV

**Files:** Create `delimited_editor.dart`. Test `test/services/edit/delimited_editor_test.dart`.

**Interfaces:** Consumes `decodeText`, `encodeText`. Produces `class DelimitedEditor implements DocumentEditor`; handles `SetCell`, `InsertRow`, `DeleteRow` with `sheet == 0`.

- [ ] **Step 1: Write failing tests**
  - `a;b\r\n"x;1";007\r\n` with `SetCell(0,1,1,'008')` gives `a;b\r\n"x;1";008\r\n`: every other character unchanged.
  - Values with the separator, a quote or a line break are quoted and quotes doubled.
  - Setting column 3 in a row with 1 field adds the missing empty fields.
  - Insert at 0, in the middle and at the end; delete the first and the last row; a file without a final newline stays without one.
  - Row and column numbers equal those of `SpreadsheetParserService.parseWorkbook` for a file with quoted line breaks and blank lines.
  - 20,001 rows or 101 columns: `EditRefused(tooLarge)`.
- [ ] **Step 2:** Run. Expected: FAIL.
- [ ] **Step 3: Implement** a tokenizer that stores each field's raw start and end; edits replace only those ranges. Choose the separator with the parser's rule; move that rule into a shared `detectDelimiter(String text, {required bool isTsv})`.
- [ ] **Step 4:** Run with `test/features/spreadsheet_parsing_test.dart`. Expected: PASS.
- [ ] **Step 5:** Commit `feat(edit): edit CSV and TSV cells and rows`.

### Task 4: Excel

**Files:** Create `ooxml_package.dart`, `xlsx_editor.dart`, `formula_engine.dart`. Test `test/services/edit/xlsx_editor_test.dart`, `formula_engine_test.dart`; fixture `test/fixtures/edit/book.xlsx` (two sheets, chart, picture, column widths, merged cells, date cell, percent cell, shared formula, `SUM`, `VLOOKUP`, calcChain).

**Interfaces:** Produces

```dart
class OoxmlPackage { OoxmlPackage(Uint8List bytes); String? read(String path); void write(String path, String xml);
  void remove(String path); Uint8List encode(); bool get isSigned; bool get isEncrypted; } // signed: any _xmlsignatures/ entry
class XlsxEditor implements DocumentEditor { Set<CellCoordinate> staleCells(int sheet); } // filled by apply
class FormulaEngine { FormulaEngine(Object? Function(String sheet, int row, int column) cell);
  FormulaResult evaluate(String formula, String sheet); }
sealed class FormulaResult {}  // FormulaValue(Object value) | FormulaError(String code) | FormulaUnsupported()
```

- [ ] **Step 1: Write failing tests**
  - Engine: `1+2*3`=7, `-2^2`=4, `10%`=0.1, `"a"&"b"`, `A1:A3` in SUM, AVERAGE, MIN, MAX, COUNT, `IF(A1>2,"y","n")`, `Sheet2!B1`, `'My Sheet'!A1`, `$A$1`; `1/0` gives `#DIV/0!`; `VLOOKUP(...)` and named ranges give `FormulaUnsupported`; a circular reference gives `FormulaUnsupported` and ends.
  - Text, number, `TRUE`, `=SUM(A1:A2)` and `'007` (text) are written correctly and read back by `SpreadsheetParserService`; the cell keeps its `s` style.
  - A date cell accepts `2026-12-28` as a serial number, in 1900 and 1904 workbooks; a percent cell accepts `12%` as 0.12.
  - Changing an input updates the dependent SUM, also across sheets and through a chain; the dependent VLOOKUP keeps its old value and is in `staleCells`.
  - Replacing a formula with a value removes its calcChain entry; an empty calcChain removes the part, its content type and its relationship.
  - `SetCell` on a shared or array formula master throws `EditRefused(locked)`; so does `ClearRow` on that row.
  - `InsertRow` at the bottom copies styles from the row above and updates `<dimension>`; any other row throws.
  - Every entry except the changed sheet, workbook.xml and calcChain.xml has identical bytes.
- [ ] **Step 2:** Run both. Expected: FAIL.
- [ ] **Step 3: Implement.** Resolve sheets through `xl/workbook.xml` and its rels, accepting `/xl/...` targets, in the same order as the viewer's tabs. Write text as `t="inlineStr"` with `xml:space="preserve"`. Set `<calcPr fullCalcOnLoad="1"/>` when the workbook has formulas. Recalculate dependents in order; a formula the engine can't tokenise is stale.
- [ ] **Step 4:** Run both. Expected: PASS. Then `soffice --headless --convert-to pdf` on an edited copy, where LibreOffice is installed: exits 0 and shows the new value.
- [ ] **Step 5:** Commit `feat(edit): edit Excel cells and recalculate common formulas`.

### Task 5: Word paragraphs

**Files:** Create `paragraph_editor.dart`. Test `test/services/edit/word_editor_test.dart`; fixture `test/fixtures/edit/letter.docx` (mixed formatting, table, picture, hyperlink, page field, footnote, tracked change, equation, text box, table of contents, tab, line break, page break).

**Interfaces:** Consumes `OoxmlPackage`. Produces

```dart
enum ParagraphDialect { word, slide }
class EditableParagraph { final String id; final List<StyledRun> runs; final List<String> atomLabels; }
class ParagraphEditor implements DocumentEditor { ParagraphEditor(Uint8List bytes, ParagraphDialect dialect);
  EditableParagraph open(String id, String shownText, List<DocumentEdit> edits); } // EditRefused locked or mismatch
```

Word ids are the position of the `w:p` among all elements with local name `p` in `word/document.xml`, in document order, starting at 0. A tab is `\t`, a line break `\n`. Anything else that is not plain run text (link, field, equation, tracked change, picture, footnote or comment mark, content control) is one atom, the character `\uFFFC`, with its visible text in `atomLabels`.

- [ ] **Step 1: Write failing tests**
  - Changing `12%` to `14%` in a paragraph with a bold word keeps every run property; only `word/document.xml` changes.
  - Inserted text takes the formatting of the character before it; at the start, of the character after it.
  - Bold, italic and underline can be switched on and off for part of a run (off writes `w:val="0"`, or `none` for underline, when a style sets it).
  - Text around a link, a page field spanning several runs and a footnote is editable; those nodes stay identical. Removing an atom throws `EditRefused(locked)`.
  - Paragraphs inside a text box, a field that crosses paragraphs (table of contents), or a deleted paragraph: `locked`.
  - `shownText` that differs from the file: `mismatch`. White space, `\u00A0` and list markers are ignored; with atoms, the plain pieces must appear in order.
  - Hindi and Arabic text and emoji survive; deleting an emoji never leaves half a surrogate pair; the characters U+0000 to U+0008 are dropped.
  - Two edits to one paragraph: the last one wins. An edit with an empty text keeps the empty paragraph and its properties.
- [ ] **Step 2:** Run. Expected: FAIL.
- [ ] **Step 3: Implement.** Flatten the paragraph into characters that each point to their source run; find the common start and end of old and new text; give new characters the neighbour's source run; set bold, italic, underline where they differ; group equal neighbours; write runs by cloning `rPr`. Keep `pPr`, bookmarks and proofing marks.
- [ ] **Step 4:** Run. Expected: PASS, and the LibreOffice conversion from Task 4 works on the copy.
- [ ] **Step 5:** Commit `feat(edit): edit Word paragraphs without touching the layout`.

### Task 6: PowerPoint text

**Files:** Modify `paragraph_editor.dart`. Test `test/services/edit/slide_editor_test.dart`; fixture `test/fixtures/edit/deck.pptx` (reordered slides, bullets, table, grouped shapes, slide number field, chart, notes).

**Interfaces:** `ParagraphEditor(bytes, ParagraphDialect.slide)`; ids are `<slide part>#<n>`, for example `ppt/slides/slide12.xml#0`, where n counts `<a:p` in that part from 0.

- [ ] **Step 1: Write failing tests**
  - Editing `ppt/slides/slide12.xml#0` changes only that part; bullets, `a:pPr` and `a:endParaRPr` stay.
  - Bold uses `b="1"`, italic `i="1"`, underline `u="sng"`; a slide number field is an atom.
  - Text in a table cell and in a grouped shape can be edited.
  - Shown text `•First point` matches `First point`; other text gives `mismatch`.
- [ ] **Step 2:** Run. Expected: FAIL.
- [ ] **Step 3: Implement** the `slide` dialect (`a:r`, `a:t`, `a:br`, `a:fld`).
- [ ] **Step 4:** Run with `word_editor_test.dart`. Expected: PASS.
- [ ] **Step 5:** Commit `feat(edit): edit text on slides`.

### Task 7: Tapping a paragraph in the viewer

A throwaway check in Chromium already proved this: every drawn paragraph carried the right link in a 400-paragraph document and a 12-slide deck, and drawing again in place took about 0.1 s and 0.4 s on a computer. Reference: `paragraph-link-spike.patch`. It also showed two faults to avoid: PPTXjs drew the old file again because a stale hidden input stayed in the page, and slides were ordered by file name instead of by the deck.

**Files:** Modify in `packages/offline_document_viewer`: `assets/engines/docx/docx-preview.js`, `assets/engines/pptx/pptxjs.js`, `assets/viewers/{bridge,docx,pptx}.js`, `assets/viewers/page.css`, `lib/src/document_view.dart`, `document_view_controller.dart`, `workspace/workspace.dart` (`_layoutRevision` + 1), `doc/engine-patches-*.md`. Test `packages/offline_document_viewer/test/edit_bridge_test.dart`, `tool/check_edit_link.js`.

**Interfaces:** Produces on `DocumentViewController`: `Future<void> setEditing(bool on)`, `Future<void> replaceBytes(Uint8List bytes)` (completes on the next `rendered`); on `DocumentView`: `void Function(String id, String shownText)? onEditTap`. Messages: `editMode {on}` to the page, `editTap {id, text}` from it.

- [ ] **Step 1: Write failing tests**
  - Dart: assets contain the `/* PATCH` marks; `editTap` calls `onEditTap`; `replaceBytes` does not show the placeholder again and fails after `renderTimeout`.
  - `check_edit_link.js` (Playwright, run by hand and noted in the tool's README): ids of drawn paragraphs match the XML for `letter.docx` and `deck.pptx`; after new bytes the new text is shown and the scroll position differs by at most 4 px; slides follow `p:sldIdLst`; headers, footers and footnotes have no id.
- [ ] **Step 2:** Run `flutter test test/edit_bridge_test.dart` in the package. Expected: FAIL.
- [ ] **Step 3: Implement** from the reference patch. Before a second PPTX render remove the old input and its handler, clear the stage and restore the scroll position. A paragraph split over two pages has the same id twice: send the joined text. In edit mode a tap on `[data-p]` sends `editTap` instead of `toggleChrome`; links do not open. Outline: `outline: 1px dashed rgba(0,122,255,.45)`. Skip the slide order change if 1.3.0 already has it.
- [ ] **Step 4:** Run both checks. Expected: PASS.
- [ ] **Step 5:** Commit `feat(viewer): link drawn paragraphs to the file for editing`.

### Task 8: Edit session and shared UI

**Files:** Create `edit_session_controller.dart`, `edit_top_bar.dart`; modify all `lib/l10n/*.arb`. Test `test/features/viewer/edit/edit_session_test.dart`.

**Interfaces:** Consumes Task 1, `EditorSession<T>`, `ToolQuotaGuard`, `DocDialog`. Produces

```dart
class EditSessionController extends ChangeNotifier {
  EditSessionController({required DocFile file, required DocumentEditor editor, required EditDraftStore drafts, required EditedCopyService copies});
  List<DocumentEdit> get edits; bool get canUndo, canRedo, hasUnsavedChanges, isSaving; SavedCopy? get saved; Uint8List get bytes;
  Future<void> add(DocumentEdit edit); Future<void> undo(); Future<void> redo();
  Future<SavedCopy> save(); Future<bool> restoreDraft(); Future<void> discard(); }
Future<EditSessionController?> startEditing(BuildContext context, WidgetRef ref, DocFile file); // null = refused, message shown
Future<bool> confirmLeaveEditing(BuildContext context, WidgetRef ref, EditSessionController session);
Future<bool> saveEditing(BuildContext context, WidgetRef ref, EditSessionController session);
class EditTopBar extends StatelessWidget // back, name, undo, redo, Save
```

English texts: `editAction` "Edit", `editSave` "Save", `editSavedAs` "Saved as {name}", `editLeaveTitle` "Save your changes?", `editLeaveBody` "Your changes are saved as a new copy. The original stays as it is.", `editKeepEditing` "Keep editing", `editDiscard` "Discard", `editRestoreTitle` "Continue your last changes?", `editRestoreBody` "You have changes to this file that were not saved.", `editSignedWarning` "This file has a digital signature. The edited copy will no longer be signed.", `editUnavailableTooLarge` "This file is too large to edit here.", `editUnavailableProtected` "Files with a password can't be edited here.", `editPartLocked` "This part can't be edited here.", `editSaveFailed` "The copy couldn't be saved. Your changes are still here.", `editSwitchedToUtf8` "Saved as UTF-8 so that all characters are kept.", `editCellStale` "Updates when you open the copy in Excel or Google Sheets.", `editAddRow` "Add row", `editDeleteRow` "Delete row", `editClearRow` "Clear row", `editDone` "Done".

- [ ] **Step 1: Write failing tests**
  - Undo and redo change `bytes`; undoing back to the last save clears `hasUnsavedChanges`.
  - The first save records one use, the second none, an unlimited user none. With the quota used up, `startEditing` shows `MonthlyLimitSheet` and returns null. If another tool uses the last free use during the session, the save still succeeds.
  - A save that throws keeps the edits and the draft and shows `editSaveFailed`.
  - Every `add` updates the draft within 3 seconds and at once when the app is paused; save and discard delete it; a found draft asks once.
  - Leaving after a save opens the copy with `context.pushReplacement('/viewer', extra: saved.file)`; Save, Discard and Keep editing each do what they say; the system Back button takes the same path.
- [ ] **Step 2:** Run. Expected: FAIL.
- [ ] **Step 3: Implement.** Save keeps the editor open and shows `editSavedAs`. Apply edits in an isolate, one at a time, the latest result wins.
- [ ] **Step 4:** Run with `flutter test test/l10n`. Expected: PASS.
- [ ] **Step 5:** Commit `feat(edit): add edit session, saving and leave dialog`.

### Task 9: Editing in the text and table viewers

**Files:** Create `cell_panel.dart`; modify `txt_viewer_screen.dart`, `spreadsheet_viewer_screen.dart`, `spreadsheet_grid.dart`. Test `test/features/viewer/edit/text_and_cell_edit_test.dart`.

**Interfaces:** Consumes Tasks 2, 3, 4, 8. `SpreadsheetGrid` gains `Set<CellCoordinate> staleCells = const {}`.

- [ ] **Step 1: Write failing tests**
  - Text: Edit shows a full-screen `TextField` with the text at the same place; undo and redo work; Save writes `ReplaceText`.
  - Table: in edit mode a tap on a cell opens the panel with the formula, or else the raw value; Done updates the grid and keeps the scroll position and sheet; a merged area edits its first cell.
  - Row header tap offers Add row and Delete row for CSV; Clear row for Excel; "Add row" under the last row for both.
  - A locked cell shows `editPartLocked`; a stale cell shows the mark, and the panel shows `editCellStale`.
  - The Edit button is absent for `xls` and `ods`, and shows `editUnavailableTooLarge` for a cut-off file.
- [ ] **Step 2:** Run. Expected: FAIL.
- [ ] **Step 3: Implement.** Show results by writing `session.bytes` to a temporary file with the same extension and calling `parseWorkbook`; keep the old grid on screen until it is ready.
- [ ] **Step 4:** Run with `spreadsheet_viewer_test.dart` and `txt_viewer_test.dart`. Expected: PASS.
- [ ] **Step 5:** Commit `feat(edit): edit text files and tables in the viewer`.

### Task 10: Editing in the Word, PowerPoint and PDF viewers

**Files:** Create `paragraph_panel.dart`, `styled_text_controller.dart`; modify `office_viewer_screen.dart`, `pdf_viewer_screen.dart`. Test `test/features/viewer/edit/paragraph_edit_test.dart`; update `office_viewer_test.dart`.

**Interfaces:** Consumes Tasks 5, 6, 7, 8. `class StyledTextController extends TextEditingController { StyledTextController(List<StyledRun> runs, List<String> atomLabels); List<StyledRun> get runs; void toggle({bool bold, bool italic, bool underline}); }`

- [ ] **Step 1: Write failing tests**
  - Controller: typing inside bold stays bold; toggling a selection splits runs; an atom shows its label in grey and can't be deleted, also not by selecting all; paste drops formatting; composing text (Hindi keyboard) is kept.
  - Panel: B, I, U, Cancel, Done; stays above the keyboard; scrolls for a long paragraph in landscape; right-to-left for Arabic.
  - Office viewer: Edit appears for docx, docm, pptx and pptm, not for doc, ppt, rtf, odt and odp; a tap opens the panel; Done calls `replaceBytes`; a refused paragraph shows `editPartLocked`.
  - PDF viewer: Edit opens a sheet with Add text (`/tools/add-text`, extra `{'filePath': path}`), Sign (`/tools/sign`, same extra) and Manage pages (`_openPagesScreen`). A PDF opened with a password shows `editUnavailableProtected`.
  - The bottom rows fit at 360 px width, text scale 1.3, in German and Hindi, with touch targets of at least 48 px.
- [ ] **Step 2:** Run. Expected: FAIL.
- [ ] **Step 3: Implement.** Hide search and rotate in edit mode; `EditTopBar` replaces the top bar.
- [ ] **Step 4:** Run with `test/features/office_viewer_test.dart` and `test/accessibility`. Expected: PASS.
- [ ] **Step 5:** Commit `feat(edit): edit Word and PowerPoint text and open the PDF tools`.

### Task 11: Check on the emulator and release build

**Files:** Modify `pubspec.yaml` (1.4.0+7), `lib/features/settings/faq_screen.dart` and the arb files (one question on editing), `packages/offline_document_viewer/CHANGELOG.md`.

- [ ] **Step 1:** `flutter analyze` (0 issues), then the full `flutter test` once. Fix, and re-run only what failed.
- [ ] **Step 2:** Build signed APK and AAB into `build\releases\1.4.0`, as for 1.3.0.
- [ ] **Step 3:** On the emulator, for each file type: open from Files, edit, undo, redo, save, save again, leave, open the copy, share it. Repeat for light and dark, portrait and landscape, Hindi and Arabic. Record passes and failures with screenshots in `build\releases\1.4.0\screenshots`.
- [ ] **Step 4:** Kill the app during editing (`adb shell am kill` after Home): the draft is offered. Fill the storage: the save fails with the message and the original is intact.
- [ ] **Step 5:** Copy the edited files to the computer. They open in LibreOffice, and in Microsoft Office where installed, without a repair message. Compare the original's SHA-256 before and after.
- [ ] **Step 6:** Commit `release: Doc View 1.4.0 (7) with document editing`. Report passed, failed and not tested.
