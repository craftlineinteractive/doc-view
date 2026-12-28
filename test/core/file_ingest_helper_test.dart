import 'dart:io';

import 'package:docview/core/utils/file_ingest_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory root;

  setUp(() {
    root = Directory.systemTemp.createTempSync('ingest_test_');
    FileIngestHelper.tempDirOverride = Directory(p.join(root.path, 'cache'))
      ..createSync();
  });

  tearDown(() {
    FileIngestHelper.tempDirOverride = null;
    root.deleteSync(recursive: true);
  });

  test('two files with the same name do not overwrite each other', () async {
    final paths = <String>[];
    for (final folder in ['a', 'b']) {
      final file = File(p.join(root.path, folder, 'invoice.pdf'))
        ..createSync(recursive: true)
        ..writeAsStringSync('content of $folder');
      paths.add(file.path);
    }

    final copies = await FileIngestHelper.ingestAll(paths, subDir: 'merge_inputs');

    expect(copies.map((c) => File(c).readAsStringSync()),
        ['content of a', 'content of b']);
    expect(copies.map(p.basename), everyElement('invoice.pdf'));
  });

  test('cleanStaleCopies removes only our old working copies', () async {
    final source = File(p.join(root.path, 'x.pdf'))..writeAsStringSync('x');
    final copy = await FileIngestHelper.ingestToCache(source.path, subDir: 'sign_inputs');
    final other = File(p.join(root.path, 'cache', 'other', 'keep.txt'))
      ..createSync(recursive: true);

    await FileIngestHelper.cleanStaleCopies();
    expect(copy.existsSync(), isTrue);

    await FileIngestHelper.cleanStaleCopies(maxAge: const Duration(seconds: -5));
    expect(copy.existsSync(), isFalse);
    expect(other.existsSync(), isTrue);
  });
}
