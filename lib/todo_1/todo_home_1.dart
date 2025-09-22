import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http1;
import 'package:quets_api_2/todo/models/todo_models.dart';
import 'package:quets_api_2/todo_1/todo_models_1/todo_model_1.dart';

class TodoHome1 extends StatefulWidget {
  const TodoHome1({super.key});

  @override
  State<TodoHome1> createState() => _TodoHome1State();
}

class _TodoHome1State extends State<TodoHome1> {
  List<TodoModel1> allTodos1 = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getAllTodo1();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo 1")),
      body: allTodos1.isNotEmpty
          ? ListView.builder(
              itemCount: allTodos1.length,
              itemBuilder: (_, index) {
                return Card(
                  elevation: 4,
                  child: CheckboxListTile(
                    title: Text(allTodos1[index].todo!),
                    subtitle: Text(allTodos1[index].userId.toString()),
                    value: allTodos1[index].completed,
                    onChanged: (value) {},
                  ),
                );
              },
            )
          : Center(child: Text("No Todo Yest")),
    );
  }

  dynamic getAllTodo1() async {
    String url = "https://dummyjson.com/todos";
    http1.Response res = await http1.get(Uri.parse(url));

    if (res.statusCode == 200) {
      dynamic mData1 = jsonDecode(res.body);
      allTodos1 = TodoDataModels1.fromJson(mData1).todos!;
      setState(() {});
    }
  }
}
