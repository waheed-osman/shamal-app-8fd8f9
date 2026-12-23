class TaskItem {
  final String id;
  String title;
  bool isCompleted;
  String category;

  TaskItem({
    required this.id,
    required this.title,
    this.isCompleted = false,
    this.category = 'عام',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'isCompleted': isCompleted,
        'category': category,
      };

  factory TaskItem.fromJson(Map<String, dynamic> json) => TaskItem(
        id: json['id'] as String,
        title: json['title'] as String,
        isCompleted: json['isCompleted'] as bool,
        category: json['category'] as String? ?? 'عام',
      );
}
