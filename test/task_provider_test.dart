import 'package:flutter_test/flutter_test.dart';
import 'package:pockettaska_mini/models/task.dart'; // Use lowercase path
import 'package:pockettaska_mini/Provider/task_provider.dart';

// Mock Task list for testing
List<Task> createMockTasks() {
  return [
    Task(id: '1', title: 'Buy milk', done: false, createdAt: DateTime.now().subtract(const Duration(days: 2))),
    Task(id: '2', title: 'Finish Flutter assignment', done: true, createdAt: DateTime.now().subtract(const Duration(days: 1))),
    Task(id: '3', title: 'Walk the dog', done: false, createdAt: DateTime.now()),
    Task(id: '4', title: 'Call the milkman', done: true, createdAt: DateTime.now().subtract(const Duration(hours: 5))),
  ];
}

void main() {
  group('TaskProvider Filter and Search Logic', () {
    late TaskProvider taskProvider;

    setUp(() {
      taskProvider = TaskProvider();
      taskProvider.tasks.addAll(createMockTasks());
    });

    test('Filter: All should return all tasks', () {
      taskProvider.updateFilter(Filter.all);
      expect(taskProvider.filteredTasks.length, 4);
    });

    test('Filter: Active should return only active tasks', () {
      taskProvider.updateFilter(Filter.active);
      expect(taskProvider.filteredTasks.length, 2);
      expect(taskProvider.filteredTasks.every((task) => !task.done), isTrue);
    });

    test('Filter: Done should return only completed tasks', () {
      taskProvider.updateFilter(Filter.done);
      expect(taskProvider.filteredTasks.length, 2);
      expect(taskProvider.filteredTasks.every((task) => task.done), isTrue);
    });

    test('Search: Query should filter tasks by title', () {
      taskProvider.updateSearchQuery('milk');
      expect(taskProvider.filteredTasks.length, 2);
      expect(taskProvider.filteredTasks.any((t) => t.id == '1'), isTrue);
      expect(taskProvider.filteredTasks.any((t) => t.id == '4'), isTrue);
    });

    test('Search and Filter: Query with Active filter', () {
      taskProvider.updateFilter(Filter.active);
      taskProvider.updateSearchQuery('milk');
      expect(taskProvider.filteredTasks.length, 1);
      expect(taskProvider.filteredTasks.first.id, '1');
    });

    test('Search and Filter: Query with Done filter', () {
      taskProvider.updateFilter(Filter.done);
      taskProvider.updateSearchQuery('milk');
      expect(taskProvider.filteredTasks.length, 1);
      expect(taskProvider.filteredTasks.first.id, '4');
    });

    test('Search: No results found', () {
      taskProvider.updateSearchQuery('xyz');
      expect(taskProvider.filteredTasks.isEmpty, isTrue);
    });
  });
}
