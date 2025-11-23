import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String priority;
  final bool done;
  final VoidCallback onToggle;

  const TaskCard({
    super.key,
    required this.title,
    required this.priority,
    required this.done,
    required this.onToggle,
  });

  Color getPriorityColor() {
    switch (priority) {
      case "high": return const Color(0xFFD4AF37);
      case "medium": return const Color(0xFFB48A3A);
      default: return const Color(0xFF6B4F2A);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: getPriorityColor().withOpacity(0.4),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: getPriorityColor().withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Checkbox(
            value: done,
            onChanged: (_) => onToggle(),
            activeColor: const Color(0xFFD4AF37),
            checkColor: Colors.black,
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: done ? Colors.white54 : Colors.white,
                decoration: done ? TextDecoration.lineThrough : null,
                fontSize: 16,
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: getPriorityColor().withOpacity(0.25),
            ),
            child: Text(
              priority.toUpperCase(),
              style: TextStyle(
                color: getPriorityColor(),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
