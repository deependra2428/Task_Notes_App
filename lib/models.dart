class Task {
  final String id;
  String title;
  DateTime date;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.date,
    this.isCompleted = false,
  });
}

class Note {
  final String id;
  String title;
  String content;

  Note({
    required this.id,
    required this.title,
    required this.content,
  });
}
