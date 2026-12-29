import 'dart:io';

import 'package:docview/core/constants/file_types.dart';
import 'package:docview/data/models/doc_file.dart';
import 'package:docview/data/repositories/file_repository.dart';
import 'package:docview/data/services/file_operations_service.dart';
import 'package:docview/data/services/public_copies.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

class _FakeFileRepository implements FileRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  @override
  Future<void> updatePath(int id, String newPath, String newName) async {}
}

void main() {
  late Directory root;
  late Directory created;
  late Directory public;
  late FileOperationsService service;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('rename_copy');
    created = await Directory(p.join(root.path, 'created')).create();
    public = await Directory(p.join(root.path, 'public')).create();
    service = FileOperationsService(
      repository: _FakeFileRepository(),
      publicCopies: PublicCopies(public.path),
    );
  });
  tearDown(() => root.delete(recursive: true));

  File put(Directory dir, String name, String text) =>
      File(p.join(dir.path, name))..writeAsStringSync(text);
  bool has(Directory dir, String name) =>
      File(p.join(dir.path, name)).existsSync();

  Future<RenameResult> rename(File file, String name) => service.rename(
        DocFile(
          id: 1,
          path: file.path,
          name: p.basename(file.path),
          extension: 'pdf',
          sizeBytes: file.lengthSync(),
          modified: DateTime(2026),
          category: FileCategory.pdf,
          isBookmarked: false,
          isImported: true,
        ),
        name,
      );

  test('the public copy of a created file gets the new name too', () async {
    put(public, 'a.pdf', 'same');
    expect(await rename(put(created, 'a.pdf', 'same'), 'b'), isA<RenameSuccess>());
    expect(has(created, 'b.pdf'), isTrue);
    expect(has(public, 'b.pdf'), isTrue);
    expect(has(public, 'a.pdf'), isFalse);
  });

  test('another document with the same name is left alone', () async {
    put(public, 'a.pdf', 'something else');
    await rename(put(created, 'a.pdf', 'same'), 'b');
    expect(has(public, 'a.pdf'), isTrue);
    expect(has(public, 'b.pdf'), isFalse);
  });

  test('never replaces a public file that has the new name', () async {
    put(public, 'a.pdf', 'same');
    final other = put(public, 'b.pdf', 'other');
    expect(await rename(put(created, 'a.pdf', 'same'), 'b'), isA<RenameSuccess>());
    expect(other.readAsStringSync(), 'other');
    expect(has(public, 'a.pdf'), isTrue);
  });

  test('a file outside the created folder does not touch the copies', () async {
    put(public, 'a.pdf', 'same');
    await rename(put(root, 'a.pdf', 'same'), 'b');
    expect(has(public, 'a.pdf'), isTrue);
  });
}
