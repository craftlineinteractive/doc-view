import 'dart:io';

import 'package:docview/core/constants/file_types.dart';
import 'package:docview/data/db/app_database.dart';
import 'package:docview/data/models/doc_file.dart';
import 'package:docview/data/repositories/file_repository.dart';
import 'package:docview/data/services/file_operations_service.dart';
import 'package:docview/data/services/public_copies.dart';
import 'package:docview/data/services/trash_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

import '../helpers/fake_database.dart';

class _FakeFileRepository implements FileRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  @override
  Future<void> deleteByIds(List<int> ids) async {}
}

void main() {
  late Directory root;
  late Directory created;
  late Directory public;
  late TrashService trash;

  setUp(() {
    root = Directory.systemTemp.createTempSync('deleted_copy');
    Directory folder(String name) =>
        Directory(p.join(root.path, name))..createSync();
    created = folder('created');
    public = folder('public');
    final bin = folder('bin');
    trash = TrashService(
      database: AppDatabase.withDatabase(FakeDatabase()),
      binDirectoryProvider: () async => bin,
      publicCopies: PublicCopies(public.path),
    );
  });
  tearDown(() => root.deleteSync(recursive: true));

  DocFile put(Directory dir, String name, String text) {
    final file = File(p.join(dir.path, name))..writeAsStringSync(text);
    return DocFile(
      id: name.hashCode,
      path: file.path,
      name: name,
      extension: 'pdf',
      sizeBytes: file.lengthSync(),
      modified: DateTime(2026),
      category: FileCategory.pdf,
      isBookmarked: false,
      isImported: true,
    );
  }

  List<String> names(Directory dir) =>
      dir.listSync().map((e) => p.basename(e.path)).toList()..sort();

  test('a deleted result takes its public copy along and comes back once',
      () async {
    put(public, 'a.pdf', 'same');
    final item = await trash.moveSingleToTrash(put(created, 'a.pdf', 'same'));
    expect(names(created), isEmpty);
    expect(names(public), isEmpty);

    await trash.restoreItem(item);
    expect(names(created), ['a.pdf']);
    expect(names(public), ['a.pdf']);
    expect(File(p.join(public.path, 'a.pdf')).readAsStringSync(), 'same');
  });

  test('several deleted results take only their own copies along', () async {
    for (final name in ['a.pdf', 'b.pdf', 'c.pdf']) {
      put(public, name, 'text of $name');
    }
    final result = await trash.moveToTrash([
      put(created, 'a.pdf', 'text of a.pdf'),
      put(created, 'b.pdf', 'text of b.pdf'),
    ]);
    expect(result.isFullSuccess, isTrue);
    expect(names(public), ['c.pdf']);
  });

  test('a public file with the same name and size but other content stays',
      () async {
    put(public, 'a.pdf', 'mine');
    final item = await trash.moveSingleToTrash(put(created, 'a.pdf', 'same'));
    await trash.restoreItem(item);
    expect(File(p.join(public.path, 'a.pdf')).readAsStringSync(), 'mine');
  });

  test('deleting a file outside the created folder leaves the copies alone',
      () async {
    put(public, 'a.pdf', 'same');
    await trash.moveSingleToTrash(put(root, 'a.pdf', 'same'));
    expect(names(public), ['a.pdf']);
  });

  test('deleting forever follows the same rules', () async {
    final service = FileOperationsService(
      repository: _FakeFileRepository(),
      publicCopies: PublicCopies(public.path),
    );
    put(public, 'a.pdf', 'same');
    put(public, 'b.pdf', 'mine');
    await service.delete([
      put(created, 'a.pdf', 'same'),
      put(created, 'b.pdf', 'text'),
    ]);
    expect(names(created), isEmpty);
    expect(names(public), ['b.pdf']);
  });
}
