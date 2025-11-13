import 'package:flutter/material.dart';
import 'package:myapp/AppRoutes.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: AppRoutes.homePage,
    routes: AppRoutes().define(),
  ));
}
