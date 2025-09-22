class TodoDataModels1 {
  List<TodoModel1>? todos;
  int? limit;
  int? total;
  int? skip;

  TodoDataModels1({
    required this.todos,
    required this.limit,
    required this.total,
    required this.skip,
  });

  factory TodoDataModels1.fromJson(Map<String, dynamic> json) {

    List<TodoModel1> mTodos1 = [];

    for(Map<String , dynamic> forEach in json["todos"]) {
      var eachTodo1 = TodoModel1.formJson(forEach);
      mTodos1.add(eachTodo1);
    }


    return TodoDataModels1(
      todos: mTodos1,
      limit: json["limit"],
      total: json["total"],
      skip: json["skip"],
    );
  }
}

class TodoModel1 {
  int? id;
  int? userId;
  String? todo;
  bool? completed;

  TodoModel1({
    required this.id,
    required this.userId,
    required this.todo,
    required this.completed,
  });

  factory TodoModel1.formJson(Map<String, dynamic> json) {
    return TodoModel1(
      id: json["id"],
      userId: json["userId"],
      todo: json["todo"],
      completed: json["completed"],
    );
  }
}
