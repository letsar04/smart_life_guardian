class Task {
final String id;
final String title;
final String? description;
final int priority; // 1 low - 3 high
final bool completed;
final DateTime createdAt;


Task({
required this.id,
required this.title,
this.description,
this.priority = 2,
this.completed = false,
DateTime? createdAt,
}) : createdAt = createdAt ?? DateTime.now();
}