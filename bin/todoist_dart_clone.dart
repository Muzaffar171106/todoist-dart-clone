import 'dart:io';

import 'package:todoist_dart_clone/tasks.dart';

void main(List<String> args) {
  try {
    final tasks = Tasks(
      File(Platform.environment['TASKS_FILE'] ?? 'tasks.json'),
    );
    stdout.writeln(tasks.run(args));
  } on FormatException catch (e) {
    stderr.writeln(e.message);
    exitCode = 64;
  } on FileSystemException catch (e) {
    stderr.writeln(e.message);
    exitCode = 1;
  }
}
