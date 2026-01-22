class Todo {
  final String id;
  final String title;
  final bool isDone;
  final int position;

  const Todo({
    required this.id,
    required this.title,
    required this.isDone,
    required this.position,
  });

  Todo copyWith({String? id, String? title, bool? isDone, int? position}) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      isDone: isDone ?? this.isDone,
      position: position ?? this.position,
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'isDone': isDone, 'position': position};
  }

  factory Todo.fromMap(Map<dynamic, dynamic> map) {
    return Todo(
      id: map['id'] as String,
      title: map['title'] as String,
      isDone: map['isDone'] as bool,
      position: map['position'] as int,
    );
  }
}
