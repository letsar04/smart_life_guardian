import 'package:flutter/material.dart';
import 'package:smartlife_guardian/presentation/widgets/task_card.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final List<Map<String, dynamic>> _tasks = [
    {
      'title': 'Planifier la semaine',
      'priority': 'high',
      'done': false,
    },
    {
      'title': 'Réorganiser le coffre sécurisé',
      'priority': 'medium',
      'done': false,
    },
    {
      'title': 'Scanner les permissions du téléphone',
      'priority': 'low',
      'done': true,
    }
  ];

  void _openAddTask() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        final titleController = TextEditingController();
        String priority = "medium";

        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Add New Task",
                style: TextStyle(
                  color: Color(0xFFD4AF37),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: titleController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Task name",
                  hintStyle: const TextStyle(color: Colors.white54),
                  filled: true,
                  fillColor: const Color(0xFF0D0D0D),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),

              const SizedBox(height: 16),
              Row(
                children: [
                  const Text("Priority:", style: TextStyle(color: Colors.white70)),
                  const SizedBox(width: 10),
                  DropdownButton<String>(
                    dropdownColor: const Color(0xFF1A1A1A),
                    value: priority,
                    items: const [
                      DropdownMenuItem(value: "low", child: Text("Low")),
                      DropdownMenuItem(value: "medium", child: Text("Medium")),
                      DropdownMenuItem(value: "high", child: Text("High")),
                    ],
                    onChanged: (v) => setState(() => priority = v!),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD4AF37),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    _tasks.add({
                      'title': titleController.text,
                      'priority': priority,
                      'done': false,
                    });
                  });

                  Navigator.pop(context);
                },
                child: const Text("Add Task"),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tasks"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Color(0xFFD4AF37)),
            onPressed: _openAddTask,
          ),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _tasks.length,
        itemBuilder: (_, i) {
          final t = _tasks[i];
          return TaskCard(
            title: t['title'],
            priority: t['priority'],
            done: t['done'],
            onToggle: () {
              setState(() => t['done'] = !t['done']);
            },
          );
        },
      ),
    );
  }
}
