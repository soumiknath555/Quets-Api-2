import 'package:flutter/material.dart';
import 'package:quets_api_2/Dashboard/dashboard_page.dart';
import 'package:quets_api_2/comments/comments_home.dart';
import 'package:quets_api_2/routes/app_routes.dart';
import 'package:quets_api_2/todo_1/todo_home_1.dart';
import 'package:quets_api_2/todo/todo_home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: AppRoutes.DASHBOARD_PAGE,
      routes:  AppRoutes.routes,
    );
  }
}

