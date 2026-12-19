import 'dart:io';

import 'package:test/test.dart';
import 'package:todoist_dart_clone/tasks.dart';

void main() {
  test('Persist, sort, complete, undo and delete', () {
    final dir = Directory.systemTemp.createTempSync('todo-test');
    final f = File('${dir.path}/tasks.json');
    addTearDown(() => dir.deleteSync(recursive: true));
    final t = Tasks(f);
    t.run(['add', '4', 'Book']);
    t.run(['add', '1', 'Code']);
    expect(Tasks(f).run([]).split('\n').first, contains('Code'));
    t.run(['done', '2']);
    expect(t.run([]), isNot(contains('Code')));
    expect(t.run(['list', 'done']), contains('Code'));
    t.run(['undo', '2']);
    t.run(['remove', '1']);
    expect(t.run([]), contains('Code'));
    expect(() => t.run(['add', '5', 'Oops']), throwsFormatException);
    expect(() => t.run(['undo', '1']), throwsFormatException);
  });
}
