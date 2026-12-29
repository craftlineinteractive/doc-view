/// A piece of paragraph text with one look.
class StyledRun {
  const StyledRun(
    this.text, {
    this.bold = false,
    this.italic = false,
    this.underline = false,
  });

  factory StyledRun.fromJson(Map<String, Object?> json) => StyledRun(
        json['text'] as String,
        bold: json['b'] == true,
        italic: json['i'] == true,
        underline: json['u'] == true,
      );

  final String text;
  final bool bold;
  final bool italic;
  final bool underline;

  Map<String, Object?> toJson() => {
        'text': text,
        if (bold) 'b': true,
        if (italic) 'i': true,
        if (underline) 'u': true,
      };

  bool hasSameLook(StyledRun other) =>
      bold == other.bold &&
      italic == other.italic &&
      underline == other.underline;

  @override
  bool operator ==(Object other) =>
      other is StyledRun && text == other.text && hasSameLook(other);

  @override
  int get hashCode => Object.hash(text, bold, italic, underline);

  @override
  String toString() => 'StyledRun(${toJson()})';
}

/// One change to the content of a document. Rows and columns count from 0.
sealed class DocumentEdit {
  const DocumentEdit();

  /// Throws a [FormatException] for an edit this version does not know.
  factory DocumentEdit.fromJson(Map<String, Object?> json) {
    int number(String key) => json[key] as int;
    return switch (json['type']) {
      'text' => ReplaceText(json['text'] as String),
      'cell' => SetCell(
          sheet: number('sheet'),
          row: number('row'),
          column: number('column'),
          input: json['input'] as String,
        ),
      'insertRow' => InsertRow(sheet: number('sheet'), row: number('row')),
      'deleteRow' => DeleteRow(number('row')),
      'clearRow' => ClearRow(sheet: number('sheet'), row: number('row')),
      'paragraph' => SetParagraph(json['id'] as String, [
          for (final run in json['runs'] as List)
            StyledRun.fromJson((run as Map).cast<String, Object?>()),
        ]),
      final type => throw FormatException('Unknown edit: $type'),
    };
  }

  Map<String, Object?> toJson();
}

/// The whole text of a TXT, MD or LOG file.
class ReplaceText extends DocumentEdit {
  const ReplaceText(this.text);

  final String text;

  @override
  Map<String, Object?> toJson() => {'type': 'text', 'text': text};
}

/// What the person typed into a cell: a value, or a formula that starts with
/// "=". An empty [input] clears the cell.
class SetCell extends DocumentEdit {
  const SetCell({
    required this.sheet,
    required this.row,
    required this.column,
    required this.input,
  });

  final int sheet;
  final int row;
  final int column;
  final String input;

  @override
  Map<String, Object?> toJson() => {
        'type': 'cell',
        'sheet': sheet,
        'row': row,
        'column': column,
        'input': input,
      };
}

/// An empty row before [row]. In Excel files only after the last row, because
/// moving rows would break formulas and charts that point at them.
class InsertRow extends DocumentEdit {
  const InsertRow({required this.sheet, required this.row});

  final int sheet;
  final int row;

  @override
  Map<String, Object?> toJson() =>
      {'type': 'insertRow', 'sheet': sheet, 'row': row};
}

/// Removes a row of a CSV or TSV file.
class DeleteRow extends DocumentEdit {
  const DeleteRow(this.row);

  final int row;

  @override
  Map<String, Object?> toJson() => {'type': 'deleteRow', 'row': row};
}

/// Empties the cells of a row in an Excel file. The row itself stays.
class ClearRow extends DocumentEdit {
  const ClearRow({required this.sheet, required this.row});

  final int sheet;
  final int row;

  @override
  Map<String, Object?> toJson() =>
      {'type': 'clearRow', 'sheet': sheet, 'row': row};
}

/// The text of one paragraph in a Word or PowerPoint file.
class SetParagraph extends DocumentEdit {
  const SetParagraph(this.id, this.runs);

  final String id;
  final List<StyledRun> runs;

  @override
  Map<String, Object?> toJson() => {
        'type': 'paragraph',
        'id': id,
        'runs': [for (final run in runs) run.toJson()],
      };
}

enum EditRefusal {
  /// The place holds something that this app can't change safely.
  locked,

  /// The edit does not fit the document it is applied to.
  mismatch,

  /// The document is too large to edit on a phone.
  tooLarge,

  /// The document has a password.
  protected,

  /// The new file did not pass the check after writing.
  damaged,
}

/// An edit or a save that was refused. The document is unchanged.
class EditRefused implements Exception {
  const EditRefused(this.reason, [this.details]);

  final EditRefusal reason;
  final String? details;

  @override
  String toString() =>
      'EditRefused(${reason.name}${details == null ? '' : ': $details'})';
}
