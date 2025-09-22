import 'package:flutter/cupertino.dart';
import 'package:quets_api_2/Dashboard/dashboard_page.dart';
import 'package:quets_api_2/Product/ui/product_details.dart';
import 'package:quets_api_2/quets/quets_home.dart';

class AppRoutes {
static const HOME_PAGE ="home";
static const DASHBOARD_PAGE ="dashboard";
static const TODO_PAGE ="todo_page";
static const TODO_1_PAGE ="todo_1_page";
static const PRODUCT_PAGE ="product_page";
static const COMMENTS_PAGE ="comments_page";

static Map<String , Widget Function(BuildContext)> routes = {
  HOME_PAGE :(context) => HomePage(),
  DASHBOARD_PAGE : (context) => DashboardPage(),


};
}