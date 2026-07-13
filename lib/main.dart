import 'package:flutter/material.dart';

import './screens/home.dart';
import './screens/create.dart';
import './screens/details.dart';
import './screens/edit.dart';
import './models/Utilisateur.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final Utilisateur utilisateur = new Utilisateur();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestion Couture',
      initialRoute: '/',
      routes: {
        '/': (context) => Home(),
        '/create': (context) => Create(),
        '/details': (context) => Details(utilisateur: utilisateur),
        '/edit': (context) => Edit(utilisateur: utilisateur),
      },
    );
  }
}