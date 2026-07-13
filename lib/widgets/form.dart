import 'package:flutter/material.dart';

class AppForm extends StatefulWidget {
  // Required for form validations
  GlobalKey<FormState>? formKey = GlobalKey<FormState>();

  // Handles text onChange
  TextEditingController? nomController;
  TextEditingController? prenomController;
  TextEditingController? ageController;

  AppForm({this.formKey, this.nomController, this.prenomController, this.ageController});

  @override
  _AppFormState createState() => _AppFormState();
}

class _AppFormState extends State<AppForm> {
  String? _validateNom(String? value) {
    return value == null || value.isEmpty ? "Nom ne peux pas etre vide" : null;
  }

  String? _validatePrenom(String? value) {
    return value == null || value.isEmpty ? "Prenom ne peux pas etre vide" : null;
  }

  String? _validateAge(String? value) {
    return value == null || value.isEmpty ? "Age ne peux pas etre vide" : null;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      child: Column(
        children: <Widget>[
          TextFormField(
            controller: widget.nomController,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(labelText: 'Nom'),
            validator: _validateNom,
          ),
          TextFormField(
            controller: widget.prenomController,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(labelText: 'Prenom'),
            validator: _validatePrenom,
          ),
          TextFormField(
            controller: widget.ageController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Age'),
            validator: _validateAge,
          ),
        ],
      ),
    );
  }
}