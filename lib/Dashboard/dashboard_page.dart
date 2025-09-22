import 'package:flutter/material.dart';
import 'package:quets_api_2/Product/ui/product_home/product_home.dart';
import 'package:quets_api_2/comments/comments_home.dart';
import 'package:quets_api_2/quets/quets_home.dart';
import 'package:quets_api_2/todo/todo_home.dart';
import 'package:quets_api_2/todo_1/todo_home_1.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  int selectedPage = 1;

  @override
  Widget build(BuildContext context) {
     List<Widget> navPages = [
      HomePage(),
      TodoHome(),
      TodoHome1(),
      CommentsHome(),
      ProductHome(),
    ];

    return Scaffold(
      body: navPages[selectedPage],
      bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.greenAccent,
          currentIndex: selectedPage,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.black,
          onTap: (value){
            selectedPage = value;
            setState(() {});
          },
          items :[
        BottomNavigationBarItem(icon: Icon(Icons.home) ,label: "Quets",),
        BottomNavigationBarItem(icon: Icon(Icons.list) ,label: "Todo"),
        BottomNavigationBarItem(icon: Icon(Icons.list) ,label: "Todo1"),
        BottomNavigationBarItem(icon: Icon(Icons.list) ,label: "Comments"),
        BottomNavigationBarItem(icon: Icon(Icons.list) ,label: "Product"),
      ]),
    );
  }
}
