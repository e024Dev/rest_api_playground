import 'package:flutter/material.dart';
import 'package:rest_api_playground/src/pages/categories_page.dart';
import 'package:rest_api_playground/src/pages/product_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CategoriesPage()
    );
  }
}