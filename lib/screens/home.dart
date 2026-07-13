import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../env.sample.dart';
import '../models/Utilisateur.dart';
import './details.dart';
import './create.dart';

class Home extends StatefulWidget {
  Home({Key? key}) : super(key: key);

  @override
  HomeState createState() => HomeState();
}

class HomeState extends State<Home> {
  Future<List<Utilisateur>>? utilisateurs;
  final utilisateurListKey = GlobalKey<HomeState>();

  @override
  void initState() {
    super.initState();
    utilisateurs = getUtilisateurList();
  }

  Future<List<Utilisateur>> getUtilisateurList() async {
    final response = await http.get(Uri.parse("${Env.URL_PREFIX}/list.php"));
    final items = json.decode(response.body).cast<Map<String, dynamic>>();
    List<Utilisateur> utilisateurs = items.map<Utilisateur>((json) {
      return Utilisateur.fromJson(json);
    }).toList();

    return utilisateurs;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: utilisateurListKey,
      appBar: AppBar(
        title: Text('Liste utilisateurs'),
      ),
      body: Center(
        child: FutureBuilder<List<Utilisateur>>(
          future: utilisateurs,
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            // By default, show a loading spinner.
            if (!snapshot.hasData) return CircularProgressIndicator();
            // Render utilisateur lists.
            return ListView.builder(
              itemCount: snapshot.data.length,
              itemBuilder: (BuildContext context, int index) {
                var data = snapshot.data[index];
                return Card(
                  child: ListTile(
                    leading: Icon(Icons.person),
                    trailing: Icon(Icons.chevron_right),
                    title: Text(

                      data.nom,
                      style: TextStyle(fontSize: 20),
                    ),
                    subtitle: Text(data.prenom),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Details(utilisateur: data),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) {
                return Create();
              },
            ),
          );
        },
      ),
    );
  }
}
