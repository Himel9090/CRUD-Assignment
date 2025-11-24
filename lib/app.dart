import 'package:flutter/material.dart';
import 'package:productmanagementapp/screens/homescreen.dart';

class crudapp extends StatelessWidget {
  const crudapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CRUD App',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
      ),
      home: Homescreen(),
    ) ;
  }
}
