import 'package:flutter/cupertino.dart';
import 'package:todolist/models/task.dart';

enum DisplayState { all, active, completed }

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [
    Task(
      id: 1,
      title: "Task 1",
      description: "Description de la première tache",
    ),
    Task(
      id: 2,
      title: "Task 2",
      description: "Description de la deuxieme tache",
    ),
    Task(
      id: 3,
      title: "Task 3",
      description: "Description de la troisieme tache",
    ),
    Task(
      id: 4,
      title: "Task 4",
      description: "Description de la quatrieme tache",
    ),
    Task(
      id: 5,
      title: "Task 5",
      description: "Description de la cinnquieme tache",
    ),
  ];

  DisplayState _displayState = DisplayState.all;

  DisplayState get displayState => _displayState;

  List<Task> get tasks {
    return switch (_displayState) {
      DisplayState.active => _tasks.where((t) => !t.completed).toList(),
      DisplayState.completed => _tasks.where((t) => t.completed).toList(),
      _ => _tasks,
    };
  }

  int get allTaskCount => _tasks.length;

  int get activeCount => _tasks.where((t) => !t.completed).length;

  int get completedCount => _tasks.where((t) => t.completed).length;

  bool? get checkBoxState {
    bool hasCompleted = _tasks.any((t) => t.completed);
    bool hasUncompleted = _tasks.any((t) => !t.completed);

    if (hasCompleted && hasUncompleted) {
      return null;
    } else if (hasCompleted) {
      return true;
    } else {
      return false;
    }
  }

  void addTask(String title, String description) {
    int taskId = DateTime.now().microsecondsSinceEpoch;
    var task = Task(id: taskId, title: title, description: description);
    _tasks.add(task);
    notifyListeners();
  }

  void updateTask(int taskId, String title, String description) {
    var task = _tasks.where((t) => t.id == taskId).first;
    task.title = title;
    task.description = description;
    notifyListeners();
  }

  void deleteTask(Task task) {
    _tasks.remove(task);
  }

  void toggleTask(Task task) {
    task.completed = !task.completed;
    notifyListeners();
  }

  void toggleAllCompleted(bool completed) {
    for (var task in _tasks) {
      task.completed = completed;
    }
    notifyListeners();
  }

  void updatDisplayState(DisplayState state) {
    _displayState = state;
    notifyListeners();
  }
}
