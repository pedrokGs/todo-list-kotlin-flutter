class Task {
  int? id;
  String title;
  String category;
  DateTime createdAt;
  DateTime dueDate;
  bool done;

  Task({
    this.id,
    required this.title,
    required this.category,
    DateTime? createdAt,
    required this.dueDate,
    this.done = false,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      category: json['category'],
      createdAt: DateTime.parse(json['createdAt']),
      dueDate: DateTime.parse(json['dueDate']),
      done: json['done'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
      'dueDate': dueDate.toIso8601String(),
      'done': done,
    };
  }
}
