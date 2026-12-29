import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:docview/core/constants/file_types.dart';
import 'package:docview/data/models/doc_file.dart';
import 'package:docview/data/models/document_edit.dart';
import 'package:docview/data/repositories/file_repository.dart';
import 'package:docview/data/services/edit/document_editor.dart';
import 'package:docview/data/services/edit/edit_draft_store.dart';
import 'package:docview/data/services/edit/edited_copy_service.dart';
import 'package:docview/data/services/pdf/pdf_output_service.dart';
import 'package:docview/data/services/permission_service.dart';
import 'package:docview/features/providers/providers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

class _Repository implements FileRepository {
  final saved = <String, DocFile>{};

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  @override
  Future<void> upsertBatch(List<DocFile> files) async {
    for (final file in files) {
      saved[file.path] = file;
    }
  }

  @override
  Future<DocFile?> getFileByPath(String path) async => saved[path];
}

class _Actions implements FileActionsController {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  @override
  void invalidateAll() {}
}

class _Permissions implements PermissionService {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  @override
  Future<bool> hasAllFilesAccess() async => true;
}

class _Output extends PdfOutputService {
  _Output(this.dir, Directory public, _Repository repository)
      : super(
          repository: repository,
          actionsController: _Actions(),
          permissionService: _Permissions(),
          publicDirectory: public,
        );

  final Directory dir;

  @override
  Future<Directory> getOutputDir() async => dir;
}

/// Replaces the whole content. A text that contains "broken" fails the check.
class _Editor implements DocumentEditor {
  const _Editor();

  @override
  bool get isSigned => false;

  @override
  Uint8List apply(List<DocumentEdit> edits) =>
      utf8.encode((edits.last as ReplaceText).text);

  @override
  void verify(Uint8List saved, List<DocumentEdit> edits) {
    if (utf8.decode(saved).contains('broken')) {
      throw const EditRefused(EditRefusal.damaged);
    }
  }
}

void main() {
  late Directory root;
  late Directory created;
  late Directory public;
  late File source;
  late DocFile original;
  late _Repository repository;
  late EditedCopyService service;

  setUp(() {
    root = Directory.systemTemp.createTempSync('edit_core_');
    created = Directory(p.join(root.path, 'created'))..createSync();
    public = Directory(p.join(root.path, 'public'))..createSync();
    source = File(p.join(root.path, 'Report.docx'))
      ..writeAsStringSync('original');
    original = DocFile(
      path: source.path,
      name: 'Report.docx',
      extension: 'docx',
      sizeBytes: 8,
      modified: source.lastModifiedSync(),
      category: FileCategory.word,
    );
    repository = _Repository();
    service = EditedCopyService(output: _Output(created, public, repository));
  });

  tearDown(() => root.deleteSync(recursive: true));

  Future<SavedCopy> save(String text, {SavedCopy? previous, DocFile? of}) =>
      service.save(
        original: of ?? original,
        editor: const _Editor(),
        edits: [ReplaceText(text)],
        previous: previous,
      );

  group('edits', () {
    test('survive a JSON round trip', () {
      const edits = <DocumentEdit>[
        ReplaceText('one\r\ntwo'),
        SetCell(sheet: 1, row: 2, column: 3, input: '=A1+1'),
        InsertRow(sheet: 0, row: 7),
        DeleteRow(4),
        ClearRow(sheet: 2, row: 5),
        SetParagraph('word/document.xml#12', [
          StyledRun('नमस्ते', bold: true),
          StyledRun(' world', italic: true, underline: true),
        ]),
      ];
      final json = jsonEncode([for (final edit in edits) edit.toJson()]);
      final back = [
        for (final item in jsonDecode(json) as List)
          DocumentEdit.fromJson(item as Map<String, Object?>),
      ];

      expect(
        [for (final edit in back) edit.runtimeType],
        [for (final edit in edits) edit.runtimeType],
      );
      expect(jsonEncode([for (final edit in back) edit.toJson()]), json);
      final cell = back[1] as SetCell;
      expect(
        [cell.sheet, cell.row, cell.column, cell.input],
        [1, 2, 3, '=A1+1'],
      );
      final paragraph = back.last as SetParagraph;
      expect(paragraph.id, 'word/document.xml#12');
      expect(paragraph.runs.first, const StyledRun('नमस्ते', bold: true));
    });

    test('an unknown edit is refused', () {
      expect(
        () => DocumentEdit.fromJson(const {'type': 'something new'}),
        throwsFormatException,
      );
    });
  });

  group('saving', () {
    test('leaves the original unchanged and names the copy "(edited)"',
        () async {
      final copy = await save('new text');

      expect(source.readAsStringSync(), 'original');
      expect(copy.file.name, 'Report (edited).docx');
      expect(copy.file.category, FileCategory.word);
      expect(File(copy.file.path).readAsStringSync(), 'new text');
      expect(File(copy.publicPath!).readAsStringSync(), 'new text');
      expect(repository.saved.keys, [copy.file.path]);
      expect(created.listSync(), hasLength(1));
    });

    test('a copy of an edited copy does not get "(edited)" twice', () async {
      final first = await save('one');
      final second = await save('two', of: first.file);

      expect(second.file.name, 'Report (edited) (1).docx');
      expect(File(first.file.path).readAsStringSync(), 'one');
    });

    test('a second save updates the same file and the same public file',
        () async {
      final first = await save('one');
      final second = await save('two, longer', previous: first);

      expect(second.file.path, first.file.path);
      expect(second.publicPath, first.publicPath);
      expect(created.listSync(), hasLength(1));
      expect(public.listSync(), hasLength(1));
      expect(File(second.file.path).readAsStringSync(), 'two, longer');
      expect(File(second.publicPath!).readAsStringSync(), 'two, longer');
      expect(second.file.sizeBytes, 11);
    });

    test('a file that fails the check is deleted', () async {
      await expectLater(
        save('broken'),
        throwsA(isA<EditRefused>()
            .having((e) => e.reason, 'reason', EditRefusal.damaged)),
      );

      expect(created.listSync(), isEmpty);
      expect(public.listSync(), isEmpty);
      expect(repository.saved, isEmpty);
    });

    test('a failed second save keeps the previous copy', () async {
      final first = await save('one');
      await expectLater(
        save('broken', previous: first),
        throwsA(isA<EditRefused>()),
      );

      expect(File(first.file.path).readAsStringSync(), 'one');
      expect(File(first.publicPath!).readAsStringSync(), 'one');
      expect(created.listSync(), hasLength(1));
    });
  });

  group('drafts', () {
    late Directory drafts;
    const edits = [ReplaceText('draft')];

    setUp(() => drafts = Directory(p.join(root.path, 'drafts')));

    EditDraftStore store() => EditDraftStore(root: drafts);

    test('can be loaded by a new store', () async {
      await store().save(source.path, edits);
      final loaded = await store().load(source.path);

      expect((loaded!.single as ReplaceText).text, 'draft');
    });

    test('are gone after delete and after saving no edits', () async {
      final first = store();
      await first.save(source.path, edits);
      await first.delete(source.path);
      expect(await store().load(source.path), isNull);

      await first.save(source.path, edits);
      await first.save(source.path, const []);
      expect(await store().load(source.path), isNull);
    });

    test('a delete right after a save wins', () async {
      final first = store();
      final saving = first.save(source.path, edits);
      final deleting = first.delete(source.path);
      await Future.wait([saving, deleting]);

      expect(await store().load(source.path), isNull);
    });

    test('are ignored after the original file changed', () async {
      await store().save(source.path, edits);
      source.writeAsStringSync('changed by another app');

      expect(await store().load(source.path), isNull);
    });

    test('a broken draft file gives null', () async {
      await store().save(source.path, edits);
      (drafts.listSync().single as File).writeAsStringSync('{"edits": [');

      expect(await store().load(source.path), isNull);
    });
  });
}
