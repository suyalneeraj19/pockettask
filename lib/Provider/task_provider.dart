import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/task.dart';

enum Filter { all, active, done }

class TaskProvider extends ChangeNotifier {
  static const _storageKey = 'pocket_tasks_v1';
  final _uuid = const Uuid();

  List<Task> _tasks = [];
  List<Task> get tasks => _tasks;

  String _searchQuery = '';
  Filter _filter = Filter.all;

  // This is the only line that was added!
  Filter get currentFilter => _filter;

  TaskProvider() {
    _loadTasks();
  }

  List<Task> get filteredTasks {
    List<Task> tasksToShow = List.from(_tasks);

    // Apply filter
    if (_filter == Filter.active) {
      tasksToShow.retainWhere((task) => !task.done);
    } else if (_filter == Filter.done) {
      tasksToShow.retainWhere((task) => task.done);
    }

    // Apply search query
    if (_searchQuery.isNotEmpty) {
      tasksToShow.retainWhere((task) => task.title.toLowerCase().contains(_searchQuery.toLowerCase()));
    }

    // Sort by creation date (newest first)
    tasksToShow.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return tasksToShow;
  }

  // --- Core Logic ---

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final tasksJson = jsonEncode(_tasks.map((task) => task.toJson()).toList());
    await prefs.setString(_storageKey, tasksJson);
    notifyListeners();
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final tasksJson = prefs.getString(_storageKey);
    if (tasksJson != null) {
      final List<dynamic> decoded = jsonDecode(tasksJson);
      _tasks = decoded.map((item) => Task.fromJson(item)).toList();
    }
    notifyListeners();
  }

  void addTask(String title) {
    if (title.trim().isEmpty) return;
    final newTask = Task(id: _uuid.v4(), title: title.trim(), createdAt: DateTime.now());
    _tasks.add(newTask);
    _saveTasks();
  }

  void toggleTask(String id) {
    final taskIndex = _tasks.indexWhere((task) => task.id == id);
    if (taskIndex != -1) {
      _tasks[taskIndex].done = !_tasks[taskIndex].done;
      _saveTasks();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    _saveTasks();
  }

  // Method for undoing actions
  void reAddTask(Task task, int index) {
    // Ensure the index is valid before inserting
    if (index >= 0 && index <= _tasks.length) {
      _tasks.insert(index, task);
    } else {
      // Fallback if index is out of bounds
      _tasks.add(task);
    }
    _saveTasks();
  }

  // --- Filter & Search Logic ---

  void updateSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void updateFilter(Filter filter) {
    _filter = filter;
    notifyListeners();
  }
}
