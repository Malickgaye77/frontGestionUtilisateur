class Utilisateur {
  final int id;
  final String nom;
  final String prenom;
  final int age;

  Utilisateur({this.id = 0, this.nom = "", this.prenom = "", this.age = 0});

  factory Utilisateur.fromJson(Map<String, dynamic> json) {
    return Utilisateur(
      id: json['Id'] is String ? int.parse(json['Id']) : (json['Id'] ?? 0),
      nom: json['nom'] ?? '',
      prenom: json['prenom'] ?? '',
      age: json['age'] is String ? int.parse(json['age']) : (json['age'] ?? 0),
    );
  }

  Map<String, dynamic> toJson() => {
    'nom': nom,
    'prenom': prenom,
    'age': age,
  };
}