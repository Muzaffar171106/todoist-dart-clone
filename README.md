# Todoist Clone · Dart CLI

Terminalda vazifalarni ustuvorlik bo‘yicha boshqarish uchun mustaqil o‘quv loyihasi. Todoist xizmatiga ulanmaydi. Dart 3.13 bilan tekshirilgan.

```sh
dart pub get
dart run todoist_dart_clone add 1 "Demo uchun test yozish"
dart run todoist_dart_clone list
dart run todoist_dart_clone done 1
dart run todoist_dart_clone list done
dart run todoist_dart_clone undo 1
dart run todoist_dart_clone remove 1
dart test
```

P1 eng muhim, P4 eng past daraja. Faqat ochiq vazifalar chiqadi. Barchasini ko‘rish uchun `list all` ishlating. Ma’lumotlar ish papkasidagi tasks.json fayliga yoziladi. Boshqa joy uchun TASKS_FILE ni sozlang.
