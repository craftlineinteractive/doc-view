import 'dart:ui';
import 'ink_stroke.dart';
import 'pdf_markup.dart';
import 'pdf_text_box.dart';
import 'placed_signature.dart';

/// Available shape types in Annotate
enum ShapeType {
  rectangle,
  ellipse,
  line,
  arrow,
}

/// Available vector stamps in Annotate
enum StampType {
  approved,
  rejected,
  draft,
  confidential,
  checkmark,
  cross,
}

/// Immutable shape annotation item
class ShapeAnnotationItem {
  const ShapeAnnotationItem({
    required this.id,
    required this.pageIndex,
    required this.type,
    required this.bounds,
    required this.strokeColorValue,
    this.strokeWidth = 2.0,
    this.fillColorValue,
    this.opacity = 1.0,
  });

  final String id;
  final int pageIndex;
  final ShapeType type;
  final Rect bounds;
  final int strokeColorValue;
  final double strokeWidth;
  final int? fillColorValue;
  final double opacity;

  ShapeAnnotationItem copyWith({
    String? id,
    int? pageIndex,
    ShapeType? type,
    Rect? bounds,
    int? strokeColorValue,
    double? strokeWidth,
    int? fillColorValue,
    double? opacity,
  }) {
    return ShapeAnnotationItem(
      id: id ?? this.id,
      pageIndex: pageIndex ?? this.pageIndex,
      type: type ?? this.type,
      bounds: bounds ?? this.bounds,
      strokeColorValue: strokeColorValue ?? this.strokeColorValue,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      fillColorValue: fillColorValue ?? this.fillColorValue,
      opacity: opacity ?? this.opacity,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'pageIndex': pageIndex,
        'type': type.name,
        'bounds': [bounds.left, bounds.top, bounds.width, bounds.height],
        'strokeColorValue': strokeColorValue,
        'strokeWidth': strokeWidth,
        'fillColorValue': fillColorValue,
        'opacity': opacity,
      };

  factory ShapeAnnotationItem.fromMap(Map<String, dynamic> map) {
    final b = (map['bounds'] as List).map((n) => (n as num).toDouble()).toList();
    return ShapeAnnotationItem(
      id: map['id'] as String,
      pageIndex: map['pageIndex'] as int,
      type: ShapeType.values.byName(map['type'] as String),
      bounds: Rect.fromLTWH(b[0], b[1], b[2], b[3]),
      strokeColorValue: map['strokeColorValue'] as int,
      strokeWidth: (map['strokeWidth'] as num).toDouble(),
      fillColorValue: map['fillColorValue'] as int?,
      opacity: (map['opacity'] as num?)?.toDouble() ?? 1.0,
    );
  }
}

/// Immutable sticky note annotation item
class StickyNoteItem {
  const StickyNoteItem({
    required this.id,
    required this.pageIndex,
    required this.position,
    required this.text,
    required this.colorValue,
  });

  final String id;
  final int pageIndex;
  final Offset position;
  final String text;
  final int colorValue;

  StickyNoteItem copyWith({
    String? id,
    int? pageIndex,
    Offset? position,
    String? text,
    int? colorValue,
  }) {
    return StickyNoteItem(
      id: id ?? this.id,
      pageIndex: pageIndex ?? this.pageIndex,
      position: position ?? this.position,
      text: text ?? this.text,
      colorValue: colorValue ?? this.colorValue,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'pageIndex': pageIndex,
        'position': [position.dx, position.dy],
        'text': text,
        'colorValue': colorValue,
      };

  factory StickyNoteItem.fromMap(Map<String, dynamic> map) {
    final p = (map['position'] as List).map((n) => (n as num).toDouble()).toList();
    return StickyNoteItem(
      id: map['id'] as String,
      pageIndex: map['pageIndex'] as int,
      position: Offset(p[0], p[1]),
      text: map['text'] as String,
      colorValue: map['colorValue'] as int,
    );
  }
}

/// Immutable vector stamp item
class StampAnnotationItem {
  const StampAnnotationItem({
    required this.id,
    required this.pageIndex,
    required this.type,
    required this.bounds,
    this.colorValue = 0xFFD32F2F,
  });

  final String id;
  final int pageIndex;
  final StampType type;
  final Rect bounds;
  final int colorValue;

  StampAnnotationItem copyWith({
    String? id,
    int? pageIndex,
    StampType? type,
    Rect? bounds,
    int? colorValue,
  }) {
    return StampAnnotationItem(
      id: id ?? this.id,
      pageIndex: pageIndex ?? this.pageIndex,
      type: type ?? this.type,
      bounds: bounds ?? this.bounds,
      colorValue: colorValue ?? this.colorValue,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'pageIndex': pageIndex,
        'type': type.name,
        'bounds': [bounds.left, bounds.top, bounds.width, bounds.height],
        'colorValue': colorValue,
      };

  factory StampAnnotationItem.fromMap(Map<String, dynamic> map) {
    final b = (map['bounds'] as List).map((n) => (n as num).toDouble()).toList();
    return StampAnnotationItem(
      id: map['id'] as String,
      pageIndex: map['pageIndex'] as int,
      type: StampType.values.byName(map['type'] as String),
      bounds: Rect.fromLTWH(b[0], b[1], b[2], b[3]),
      colorValue: (map['colorValue'] as int?) ?? 0xFFD32F2F,
    );
  }
}

/// Discriminated union of atomic PDF editor operations.
sealed class PdfEditOperation {
  const PdfEditOperation();
  Map<String, dynamic> toMap();
  factory PdfEditOperation.fromMap(Map<String, dynamic> map) {
    final opType = map['opType'] as String;
    switch (opType) {
      case 'addMarkup':
        return AddMarkupOp(TextMarkup.fromMap(map['markup'] as Map<String, dynamic>));
      case 'addStroke':
        return AddStrokeOp(InkStroke.fromMap(map['stroke'] as Map<String, dynamic>));
      case 'addShape':
        return AddShapeOp(ShapeAnnotationItem.fromMap(map['shape'] as Map<String, dynamic>));
      case 'addStickyNote':
        return AddStickyNoteOp(StickyNoteItem.fromMap(map['note'] as Map<String, dynamic>));
      case 'addStamp':
        return AddStampOp(StampAnnotationItem.fromMap(map['stamp'] as Map<String, dynamic>));
      case 'addTextBox':
        return AddTextBoxOp(PdfTextBox.fromMap(map['box'] as Map<String, dynamic>));
      case 'addSignature':
        return AddSignatureOp(PlacedSignature.fromMap(map['sig'] as Map<String, dynamic>));
      case 'deleteItem':
        return DeleteItemOp(map['id'] as String);
      default:
        throw ArgumentError('Unknown operation type: $opType');
    }
  }
}

class AddMarkupOp extends PdfEditOperation {
  const AddMarkupOp(this.markup);
  final TextMarkup markup;
  @override
  Map<String, dynamic> toMap() => {'opType': 'addMarkup', 'markup': markup.toMap()};
}

class AddStrokeOp extends PdfEditOperation {
  const AddStrokeOp(this.stroke);
  final InkStroke stroke;
  @override
  Map<String, dynamic> toMap() => {'opType': 'addStroke', 'stroke': stroke.toMap()};
}

class AddShapeOp extends PdfEditOperation {
  const AddShapeOp(this.shape);
  final ShapeAnnotationItem shape;
  @override
  Map<String, dynamic> toMap() => {'opType': 'addShape', 'shape': shape.toMap()};
}

class AddStickyNoteOp extends PdfEditOperation {
  const AddStickyNoteOp(this.note);
  final StickyNoteItem note;
  @override
  Map<String, dynamic> toMap() => {'opType': 'addStickyNote', 'note': note.toMap()};
}

class AddStampOp extends PdfEditOperation {
  const AddStampOp(this.stamp);
  final StampAnnotationItem stamp;
  @override
  Map<String, dynamic> toMap() => {'opType': 'addStamp', 'stamp': stamp.toMap()};
}

class AddTextBoxOp extends PdfEditOperation {
  const AddTextBoxOp(this.box);
  final PdfTextBox box;
  @override
  Map<String, dynamic> toMap() => {'opType': 'addTextBox', 'box': box.toMap()};
}

class AddSignatureOp extends PdfEditOperation {
  const AddSignatureOp(this.signature);
  final PlacedSignature signature;
  @override
  Map<String, dynamic> toMap() => {'opType': 'addSignature', 'sig': signature.toMap()};
}

class DeleteItemOp extends PdfEditOperation {
  const DeleteItemOp(this.id);
  final String id;
  @override
  Map<String, dynamic> toMap() => {'opType': 'deleteItem', 'id': id};
}
