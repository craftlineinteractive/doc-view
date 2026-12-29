# Doc View: editing design

Dec 28, 2026 · @Prince

People will be able to fix the content of a Word, Excel, PowerPoint, CSV or text file inside Doc View, offline, while its layout stays as it was. Editing ships as version 1.4.0, after 1.3.0 has passed its full check.

## What people can edit

| File | Editable | Not editable |
| --- | --- | --- |
| Text (.txt, .md, .log) | All text, with undo and redo | Files over 1 MB, because the app reads only the first 1 MB |
| CSV, TSV | Any cell; add or delete a row anywhere | Files over 20,000 rows or 100 columns, which the app shows only in part |
| Excel (.xlsx, .xlsm) | Cell values and formulas; add a row at the bottom; clear a row | Charts, pictures, merged areas, new sheets, rows added in the middle |
| Word (.docx, .docm) | Text of a paragraph or table cell; bold, italic, underline | Pictures, tables, headers, footers, page design |
| PowerPoint (.pptx, .pptm) | Text in each text box | Slides, pictures, animations, design |
| PDF | Edit button with the existing Add text, Sign and Manage pages tools | The PDF’s own printed text |

These stay view-only: .doc, .xls, .ppt, .rtf, OpenDocument files, and files with a password. Highlighting and drawing on PDFs stay out because the Annotate tool was removed.

## How it works for the user

1. The viewer shows an **Edit** button in the bottom row.
2. In edit mode, editable parts show a thin outline. A tap opens the text in a panel above the keyboard.
3. **Done** puts the change into the document. Undo and redo cover the whole session.
4. **Save** creates a copy named `Report (edited).docx` and opens it. Saving again in the same session updates that copy.
5. Leaving with unsaved changes asks: Save, Discard or Keep editing. If Android closes the app, the changes are offered again next time.

```
 ‹  Report.docx            ↶  ↷   Save
 ┌────────────────────────────────────┐
 │ Quarterly report                   │
 │ ┌────────────────────────────────┐ │
 │ │ Sales grew by 12% in March.    │ │  ← tapped
 │ └────────────────────────────────┘ │
 │ [ chart stays as it is ]           │
 ├────────────────────────────────────┤
 │ Sales grew by 14% in March.|       │
 │ B   I   U            Cancel   Done │
 └────────────────────────────────────┘
```

## Rules that protect files

- The original file is never changed.
- Only the edited text is rewritten. Every other part of the file is copied across untouched.
- After saving, the app reopens the copy and checks it. If that fails, it removes the copy, keeps the edits and shows an error.
- If the app can’t match a tapped part to the exact text in the file, that part can’t be edited. It never guesses.
- Text files keep their encoding and line endings. CSV files keep their separator.
- A file with a digital signature shows a warning that the edited copy will no longer be signed.

## Excel totals

The app recalculates common formulas after an edit: plus, minus, times, divide, SUM, AVERAGE, MIN, MAX, COUNT and IF. A cell that depends on any other formula shows a small mark, and gets its new result when the copy is opened in Excel or Google Sheets.

## Approaches

| Approach | Good | Bad |
| --- | --- | --- |
| **Change the content, keep the layout (chosen by Prince)** | Works offline, small, least likely to damage a file | No new slides or page design |
| Convert to a simple editor | Quicker to build | Complex files can lose their layout when saved |
| Build in a full office editor | Closest to Microsoft Office | Far larger app; open-source duties or a paid licence |

## For the builder

- Office files are zip packages of XML. Change the XML part directly and copy the other parts across. Don’t save through the `excel` package: users report that it [loses column widths](https://github.com/justkawal/excel/issues/277).
- Word and PowerPoint are drawn in the existing web view (docx-preview and PPTXjs). Each drawn paragraph needs a link back to its place in the XML. This is the main technical risk, so prove it first on real files.
- Compare the text on screen with the text in the XML before opening the panel.
- Keep the formatting of unchanged text. New text takes the formatting of the character before it.
- Fields, equations and tracked changes inside a paragraph are locked.
- Reuse the viewers, the draft autosave and save checks of the PDF tools, the output folder, and the translations for all languages.
- Build order: text and CSV, Excel, Word, PowerPoint, then the PDF button. Commit each part after it is verified.

## Done when

- Changing one word or cell leaves every other part of the file identical, for every test file.
- Edited copies open without a repair message in LibreOffice, and in Microsoft Office where available.
- Editing works in light and dark, portrait and landscape, and in Hindi and Arabic.
- A failed save, a full phone or a closed app never loses the original.

## Decisions to check

Prince chose the approach. These are Claude’s proposals:

1. Saving always makes a copy; there is no overwrite option.
2. The first save of an editing session counts as one of the 30 free tool uses per month. Premium users have no limit.
3. Excel can add a row only at the bottom, because adding one in the middle can break formulas and charts.
4. Editing waits for 1.4.0, so it can’t delay the tested 1.2.0 and 1.3.0 builds.
