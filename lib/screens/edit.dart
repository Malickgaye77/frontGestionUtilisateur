import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../env.sample.dart';
import '../models/Utilisateur.dart';
import '../widgets/form.dart';

class Edit extends StatefulWidget {
  final Utilisateur utilisateur;

  Edit({required this.utilisateur});

  @override
  _EditState createState() => _EditState();
}

class _EditState extends State<Edit> {
  final formKey = GlobalKey<FormState>();

  TextEditingController? nomController;
  TextEditingController? prenomController;
  TextEditingController? ageController;

  Future editUtilisateur() async {
    return await http.post(
      Uri.parse("${Env.URL_PREFIX}/update.php"),
      body: {
        "id": widget.utilisateur.id.toString(),
        "nom": nomController!.text.toString(),
        "prenom": prenomController!.text.toString(),
        "age": ageController!.text.toString()
      },
    );
  }

  void onConfirm(context) async {
    await editUtilisateur();
  }

  @override
  void initState() {
    nomController = TextEditingController(text: widget.utilisateur.nom);
    prenomController = TextEditingController(text: widget.utilisateur.prenom);
    ageController = TextEditingController(text: widget.utilisateur.age.toString());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit"),
      ),
      bottomNavigationBar: BottomAppBar(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
          onPressed: () {
            onConfirm(context);
          },
          child: Text('Confirm'),
        ),
      ),
      body: Container(
        height: double.infinity,
        padding: EdgeInsets.all(20),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(12),
            child: AppForm(
              formKey: formKey,
              nomController: nomController,
              prenomController: prenomController,
              ageController: ageController,
            ),
          ),
        ),
      ),
    );
  }
}