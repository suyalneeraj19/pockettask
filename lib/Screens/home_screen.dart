import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task.dart';
import '../Provider/task_provider.dart';
import '../Provider/theme_provider.dart';
import '../widgets/custom_checkbox.dart';
import '../widgets/task_progress_painter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _taskTitleController = TextEditingController();
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _taskTitleController.dispose();
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      context.read<TaskProvider>().updateSearchQuery(query);
    });
  }

  void _addTask() {
    if (_taskTitleController.text.trim().isEmpty) {
      return; // Silently ignore empty submissions
    }
    context.read<TaskProvider>().addTask(_taskTitleController.text);
    _taskTitleController.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        leadingWidth: 100,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Consumer<TaskProvider>(
            builder: (context, provider, child) {
              final totalTasks = provider.tasks.length;
              final doneTasks = provider.tasks.where((t) => t.done).length;
              final progress = totalTasks == 0 ? 0.0 : doneTasks / totalTasks;

              return Row(
                children: [
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: CustomPaint(
                      painter: TaskProgressPainter(
                        progress: progress,
                        backgroundColor: theme.colorScheme.onSurface.withOpacity(0.2),
                        progressColor: theme.colorScheme.secondary,
                      ),
                      child: Center(
                        child: Text(
                          '$doneTasks/$totalTasks',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        title: const Text('PocketTasks'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(themeProvider.themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              themeProvider.toggleTheme();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            _buildAddTaskSection(),
            const SizedBox(height: 24),
            _buildSearchAndFilterSection(),
            const SizedBox(height: 16),
            Expanded(child: _buildTaskList()),
          ],
        ),
      ),
    );
  }

  Widget _buildAddTaskSection() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _taskTitleController,
            decoration: const InputDecoration(hintText: 'Add Task'),
            onSubmitted: (_) => _addTask(),
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton(onPressed: _addTask, child: const Text('Add')),
      ],
    );
  }

  Widget _buildSearchAndFilterSection() {
    return Column(
      children: [
        TextField(
          controller: _searchController,
          decoration: const InputDecoration(hintText: 'Search', prefixIcon: Icon(Icons.search)),
          onChanged: _onSearchChanged,
        ),
        const SizedBox(height: 16),
        Consumer<TaskProvider>(
          builder: (context, provider, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children:
                  Filter.values.map((filter) {
                    final isSelected = provider.currentFilter == filter;
                    return TextButton(
                      onPressed: () => provider.updateFilter(filter),
                      style: TextButton.styleFrom(
                        backgroundColor: isSelected ? Theme.of(context).primaryColor.withOpacity(0.1) : Colors.transparent,
                      ),
                      child: Text(
                        filter.name[0].toUpperCase() + filter.name.substring(1),
                        style: TextStyle(
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected ? Theme.of(context).primaryColor : Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    );
                  }).toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTaskList() {
    return Consumer<TaskProvider>(
      builder: (context, provider, child) {
        final tasks = provider.filteredTasks;
        if (tasks.isEmpty) {
          return Center(child: Text('No tasks here!', style: TextStyle(color: Colors.grey.shade500)));
        }
        return ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            final task = tasks[index];
            return Dismissible(
              key: ValueKey(task.id),
              direction: DismissDirection.endToStart,
              background: Container(
                color: Colors.redAccent,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20.0),
                child: const Icon(Icons.delete_sweep, color: Colors.white),
              ),
              onDismissed: (direction) {
                final originalTask = Task.fromJson(task.toJson());
                final originalIndex = provider.tasks.indexWhere((t) => t.id == task.id);
                provider.deleteTask(task.id);
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text('Task "${task.title}" deleted'),
                      action: SnackBarAction(
                        label: 'UNDO',
                        onPressed: () {
                          provider.reAddTask(originalTask, originalIndex);
                        },
                      ),
                    ),
                  );
              },
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                leading: CustomCheckbox(
                  isDone: task.done,
                  onTap: () {
                    // This is the restored undo logic for toggling a task
                    provider.toggleTask(task.id);
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(task.done ? 'Task marked as active.' : 'Task marked as done.'),
                          action: SnackBarAction(
                            label: 'UNDO',
                            onPressed: () {
                              // Simply toggle it back
                              provider.toggleTask(task.id);
                            },
                          ),
                        ),
                      );
                  },
                ),
                title: Text(
                  task.title,
                  style: TextStyle(
                    decoration: task.done ? TextDecoration.lineThrough : null,
                    color: task.done ? Theme.of(context).colorScheme.onSurface.withOpacity(0.5) : Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
