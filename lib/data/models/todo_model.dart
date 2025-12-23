class TodoModel {
  String? name;
  DateTime? createdAt;

  TodoModel({this.name, this.createdAt});

  @override
  String toString() => 'todo(name:$name, createdAt: $createdAt)';
}
