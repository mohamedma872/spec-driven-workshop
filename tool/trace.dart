// Follows every requirement ID from its spec to the tests named after it.
//
//   dart run tool/trace.dart              a table in the terminal
//   dart run tool/trace.dart --markdown   the same table in Markdown, for check.md
//   dart run tool/trace.dart --strict     fail when a confirmed requirement has no test
//
// A requirement is a heading like "### CHK-103 Delivery fee" in specs/<feature>/spec.md.
// A test counts for it when the test name starts with the ID: test('CHK-103 ...').
// Requirements with "Status: Open" or "Status: Superseded" are listed but not required.
import 'dart:io';

final _heading = RegExp(r'^###\s+([A-Z]{2,6}-\d{3})\b(.*)$');
final _status = RegExp(r'^\s*-?\s*Status:\s*(\w+)', caseSensitive: false);
final _testName = RegExp(r'''(?:testWidgets|test)\(\s*['"]((?:[A-Z]{2,6}-\d{3}[\s,]*)+)''');
final _id = RegExp(r'[A-Z]{2,6}-\d{3}');

class _Requirement {
  _Requirement(this.spec, this.id, this.name, this.status, this.tests);

  final String spec;
  final String id;
  final String name;
  final String status;
  final List<String> tests;

  bool get optional => const ['open', 'superseded'].contains(status.toLowerCase());
  String get mark => tests.isNotEmpty ? 'tested' : (optional ? status : 'MISSING');
}

void main(List<String> args) {
  final strict = args.contains('--strict');
  final markdown = args.contains('--markdown');

  final testsById = <String, List<String>>{};
  final testDir = Directory('test');
  if (testDir.existsSync()) {
    for (final file in testDir.listSync(recursive: true).whereType<File>()) {
      if (!file.path.endsWith('_test.dart')) continue;
      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        for (final match in _testName.allMatches(lines[i])) {
          for (final id in _id.allMatches(match.group(1)!)) {
            testsById.putIfAbsent(id.group(0)!, () => []).add('${file.path}:${i + 1}');
          }
        }
      }
    }
  }

  final specsDir = Directory('specs');
  final specs = (specsDir.existsSync() ? specsDir.listSync() : <FileSystemEntity>[])
      .whereType<Directory>()
      .map((dir) => File('${dir.path}/spec.md'))
      .where((file) => file.existsSync())
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));

  final requirements = <_Requirement>[];
  for (final spec in specs) {
    final lines = spec.readAsLinesSync();
    for (var i = 0; i < lines.length; i++) {
      final heading = _heading.firstMatch(lines[i]);
      if (heading == null) continue;
      var status = 'Confirmed';
      for (var j = i + 1; j < lines.length && !lines[j].startsWith('#'); j++) {
        final s = _status.firstMatch(lines[j]);
        if (s != null) status = s.group(1)!;
      }
      final id = heading.group(1)!;
      requirements.add(_Requirement(spec.path, id, heading.group(2)!.trim(), status, testsById[id] ?? const []));
    }
  }

  final required = requirements.where((r) => !r.optional).toList();
  final covered = required.where((r) => r.tests.isNotEmpty).length;
  final known = {for (final r in requirements) r.id};
  final unknown = testsById.keys.where((id) => !known.contains(id)).toList()..sort();

  if (markdown) {
    stdout.writeln('| ID | Requirement | Tests | |');
    stdout.writeln('|---|---|---|---|');
    for (final r in requirements) {
      final icon = r.tests.isNotEmpty ? '✅' : (r.optional ? '⏸️' : '❌');
      stdout.writeln('| ${r.id} | ${r.name} | ${r.tests.length} | $icon ${r.mark} |');
    }
    stdout.writeln('\n$covered of ${required.length} requirements have a test.');
  } else {
    String? current;
    for (final r in requirements) {
      if (r.spec != current) stdout.writeln('\n${current = r.spec}');
      final count = '${r.tests.length} test${r.tests.length == 1 ? '' : 's'}';
      stdout.writeln('  ${r.mark.padRight(7)}  ${r.id}  ${count.padRight(8)}  ${r.name}');
    }
    for (final id in unknown) {
      stdout.writeln('\nWARNING: tests name $id, but no spec has it: ${testsById[id]!.first}');
    }
    stdout.writeln('\n$covered of ${required.length} requirements have a test.');
  }

  if (strict && covered < required.length) {
    stderr.writeln('Every confirmed requirement needs at least one test named after its ID.');
    exit(1);
  }
}
