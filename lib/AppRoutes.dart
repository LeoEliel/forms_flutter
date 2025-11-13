import 'package:flutter/material.dart';
import 'package:myapp/home_page.dart';
import 'package:myapp/details_page.dart';

class AppRoutes {
  static const homePage = '/homePage';
  static const detailsPage = '/detailsPage';

  Map<String, WidgetBuilder>  define(){
    return {
      homePage: (BuildContext context) => HomePage(),
      detailsPage: (BuildContext context) => DetailsPage(),
    };
  }
}