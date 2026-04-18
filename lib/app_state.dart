import 'package:flutter/material.dart';
import 'models.dart';

class AppState extends ChangeNotifier {
  final List<Task> _tasks = [];
  final List<Note> _notes = [
    Note(id: '1', title: 'Idea', content: 'Create a Flutter desktop app next.'),
    Note(id: '2', title: 'Groceries', content: 'Buy milk, eggs, and bread.'),
    Note(id: '3', title: 'Meeting', content: 'Design review at 3 PM.'),
  ];

  List<Task> get tasks => _tasks;
  List<Note> get notes => _notes;

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void toggleTaskComplete(String id) {
    final task = _tasks.firstWhere((t) => t.id == id);
    task.isCompleted = !task.isCompleted;
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void addNote(Note note) {
    _notes.add(note);
    notifyListeners();
  }

  void deleteNote(String id) {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }
}

final appState = AppState();
