class TodoDataModels {
  int? limit;
  int? skip;
  int? total;
  List<TodoModels>? todos;

  TodoDataModels({
    required this.limit,
    required this.skip,
    required this.total,
    required this.todos,
  });

  factory TodoDataModels.foromJson(Map<String, dynamic> json) {
    List<TodoModels> mTodo = [];

    for(Map<String , dynamic> eachTodo in json['todos']) {
      var eachModel = TodoModels.fromJson(eachTodo);
      mTodo.add(eachModel);
    }


    return TodoDataModels(
      limit: json['limit'],
      skip: json['skip'],
      total: json['total'],
      todos: mTodo,
    );
  }
}

class TodoModels {
  String? todo;
  int? userId;
  int? id;
  bool? completed;

  TodoModels({
    required this.todo,
    required this.completed,
    required this.id,
    required this.userId,
  });

  factory TodoModels.fromJson(Map<String, dynamic> json) {
    return TodoModels(
      todo: json['todo'],
      completed: json['completed'],
      id: json['id'],
      userId: json['userId'],
    );
  }
}
