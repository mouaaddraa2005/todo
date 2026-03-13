import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/todo.dart';
import '../controllers/task_controller.dart'; // ← one import, remove duplicate

class Task extends StatefulWidget {
  final Function(int) onNavigate; // ← add this
  const Task({super.key, required this.onNavigate});

  @override
  State<Task> createState() => _TaskState();
}

class _TaskState extends State<Task> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TaskController>().loadTasks(); // ← () not < after TaskController
    });
  }

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoList>().todos;
    final controller = context.watch<TaskController>();
    final screenWidth = MediaQuery.of(context).size.width;

    if (controller.isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.green),
            SizedBox(height: 16),
            Text('Loading...', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    if (controller.hasError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off, size: 60, color: Colors.grey),
            const Text('Failed to load tasks'),
            ElevatedButton(
              onPressed: () => context.read<TaskController>().loadTasks(), // ← use controller
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      key: _scaffoldKey,
      drawer: Drawer(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green.shade200, Colors.green.shade600],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const UserAccountsDrawerHeader(
                decoration: BoxDecoration(color: Colors.transparent),
                accountName: Text(""),
                accountEmail: Text(""),
              ),
              _buildDrawerItem(icon: Icons.task, text: "Tasks", onTap: () {
                widget.onNavigate(0);
                _scaffoldKey.currentState?.closeDrawer();
              }),
              _buildDrawerItem(icon: Icons.calendar_month, text: "Calendar", onTap: () {
                widget.onNavigate(1);
                _scaffoldKey.currentState?.closeDrawer();
              }),
              _buildDrawerItem(icon: Icons.settings, text: "Settings", onTap: () {
                widget.onNavigate(2);
                _scaffoldKey.currentState?.closeDrawer();
              }),
             ],
          ),
        ),
      ),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        title: const Text("Tasks"),
      ),
      body: todos.isEmpty
          ? Center(
        child: Image.asset('assets/img.webp', width: screenWidth * 0.6),
      )
          : RefreshIndicator(
        onRefresh: () => context.read<TaskController>().loadTasks(),
        child: ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: todos.length,
          itemBuilder: (context, index) {
            final todo = todos[index];
            return Dismissible(
              key: ValueKey(todo.apiId),
              background: Container(
                color: Colors.green,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Icon(Icons.check, color: Colors.white),
              ),
              secondaryBackground: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              confirmDismiss: (direction) async {
                if (direction == DismissDirection.startToEnd) {
                  await context.read<TaskController>().toggleTask(
                    index, todo.apiId, todo.isDone,
                  );
                  return false;
                } else if (direction == DismissDirection.endToStart) {
                  return true;
                }
                return false;
              },
              onDismissed: (direction) async {
                await context.read<TaskController>().deleteTask(
                  index, todo.apiId,
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Task "${todo.title}" deleted')),
                );
              },
              child: ListTile(
                leading: Checkbox(
                  value: todo.isDone,
                  onChanged: (_) async {
                    await context.read<TaskController>().toggleTask(
                      index, todo.apiId, todo.isDone,
                    );
                  },
                ),
                title: Text(
                  todo.title,
                  style: TextStyle(
                    decoration: todo.isDone ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: todo.description != null
                    ? Text(todo.description!)
                    : null,
              ),
            );
          },
        ),
      ),
    );
  }
}

Widget _buildDrawerItem({
  required IconData icon,
  required String text,
  required VoidCallback onTap,
}) {
  return ListTile(
    leading: Icon(icon, color: Colors.white),
    title: Text(text, style: const TextStyle(color: Colors.white, fontSize: 18)),
    hoverColor: Colors.white24,
    onTap: onTap,
  );
}