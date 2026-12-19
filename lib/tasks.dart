import 'dart:convert';
import 'dart:io';

class Tasks {
  final File file;
  Tasks(this.file);

  List<Map<String, dynamic>> read() {
    if (!file.existsSync()) return [];
    final data = jsonDecode(file.readAsStringSync()) as List;
    return data.cast<Map<String, dynamic>>().toList();
  }

  String run(List<String> args) {
    final rows = read();
    final command = args.firstOrNull;
    if (command == 'list' || command == null) {
      final filter = args.elementAtOrNull(1) ?? 'open';
      if (!['open', 'all', 'done'].contains(filter)) {
        throw FormatException('list open|all|done');
      }
      final view = rows
          .where((r) => filter == 'all' || r['done'] == (filter == 'done'))
          .toList();
      view.sort((a, b) => (a['priority'] as int).compareTo(b['priority']));
      return view.isEmpty
          ? 'Vazifa yo‘q'
          : view
                .map(
                  (r) =>
                      "${r['done'] ? '[x]' : '[ ]'} #${r['id']} P${r['priority']}  ${r['title']}",
                )
                .join('\n');
    }
    if (command == 'add') {
      final p = int.tryParse(args.elementAtOrNull(1) ?? '') ?? 0;
      final title = args.skip(2).join(' ').trim();
      if (p < 1 || p > 4 || title.isEmpty) {
        throw FormatException('add 1..4 "Vazifa"');
      }
      final id = DateTime.now().millisecondsSinceEpoch;
      rows.add({
        'id': rows.isEmpty ? 1 : (rows.last['id'] as int) + 1,
        'priority': p,
        'title': title,
        'done': false,
        'created': id,
      });
    } else if (['done', 'undo', 'remove'].contains(command)) {
      final id = int.tryParse(args.elementAtOrNull(1) ?? '');
      final row = rows.where((r) => r['id'] == id).firstOrNull;
      if (row == null) throw FormatException('Vazifa topilmadi');
      if (command == 'remove') {
        rows.remove(row);
      } else {
        row['done'] = command == 'done';
      }
    } else {
      throw FormatException('add | list | done | undo | remove');
    }
    file.writeAsStringSync(jsonEncode(rows), flush: true);
    return 'Saqlandi';
  }
}
