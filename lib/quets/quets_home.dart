import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> mQuets = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getQuets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quets "), centerTitle: true),
      body: mQuets.isNotEmpty
          ? ListView.builder(
          itemCount: mQuets.length,
          itemBuilder: (_ , index) {
            return Card(
              child: ListTile(
                title: Text(mQuets[index]["quote"]),
                subtitle: Text(mQuets[index]["author"]),
              ),
            );
      })
          : Center(child: Text("No Quets Yest")),
    );
  }

  void getQuets() async {
    String url = "https://dummyjson.com/quotes";
    http.Response res = await http.get(Uri.parse(url));

    if (res.statusCode == 200) {
      print(res.body);
      dynamic mData = jsonDecode(res.body);
      mQuets = mData["quotes"];
      setState(() {});
    }
  }
}
