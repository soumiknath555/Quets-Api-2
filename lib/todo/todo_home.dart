import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:quets_api_2/todo/models/todo_models.dart';

class TodoHome extends StatefulWidget {
  const TodoHome({super.key});

  @override
  State<TodoHome> createState() => _TodoHomeState();
}

class _TodoHomeState extends State<TodoHome> {
  TodoDataModels? mTodo;

  List<TodoModels> allTodo = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getTodo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Container(
          child: allTodo.isNotEmpty
              ? ListView.builder(
              itemCount: allTodo.length,
              itemBuilder: (_, index) {
                return Card(
                  elevation: 10,
                  child: CheckboxListTile(
                    onChanged: (value){},
                    value: allTodo[index].completed,
                    title:Text(allTodo[index].todo!) ,
                    subtitle: Text(allTodo[index].userId.toString()),
                  ),
                );
                        })
              : Center(child: Text("No Todo Yest")),
        ),
      ),
    );
  }

  dynamic getTodo() async {
    String url = "https://dummyjson.com/todos";
    http.Response res = await http.get(Uri.parse(url));

    if (res.statusCode == 200) {
      dynamic mData = jsonDecode(res.body);
      allTodo = TodoDataModels.foromJson(mData).todos!;
      setState(() {});
    }
  }
}
