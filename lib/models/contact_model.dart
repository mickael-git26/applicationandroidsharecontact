import 'dart:convert'; // AJOUT DE CET IMPORT

class Contact {
  int? id;
  String? photoPath;
  String nom;
  String prenom;
  String email;
  String pays;
  String indicatif;
  String telephone;
  String dateNaissance;
  String? note;
  DateTime dateCreation;

  Contact({
    this.id,
    this.photoPath,
    required this.nom,
    required this.prenom,
    required this.email,
    required this.pays,
    required this.indicatif,
    required this.telephone,
    required this.dateNaissance,
    this.note,
    required this.dateCreation,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'photoPath': photoPath,
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'pays': pays,
      'indicatif': indicatif,
      'telephone': telephone,
      'dateNaissance': dateNaissance,
      'note': note,
      'dateCreation': dateCreation.toIso8601String(),
    };
  }

  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      id: map['id'],
      photoPath: map['photoPath'],
      nom: map['nom'],
      prenom: map['prenom'],
      email: map['email'],
      pays: map['pays'],
      indicatif: map['indicatif'],
      telephone: map['telephone'],
      dateNaissance: map['dateNaissance'],
      note: map['note'],
      dateCreation: DateTime.parse(map['dateCreation']),
    );
  }

  String toJsonString() {
    return json.encode({ // json EST MAINTENANT IMPORTÉ
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'pays': pays,
      'indicatif': indicatif,
      'telephone': telephone,
      'dateNaissance': dateNaissance,
      'note': note ?? '',
      'photoPath': photoPath ?? '',
    });
  }

  factory Contact.fromJsonString(String jsonString) {
    final map = json.decode(jsonString); // json EST MAINTENANT IMPORTÉ
    return Contact(
      nom: map['nom'] ?? '',
      prenom: map['prenom'] ?? '',
      email: map['email'] ?? '',
      pays: map['pays'] ?? '',
      indicatif: map['indicatif'] ?? '',
      telephone: map['telephone'] ?? '',
      dateNaissance: map['dateNaissance'] ?? '',
      note: map['note'],
      photoPath: map['photoPath'],
      dateCreation: DateTime.now(),
    );
  }
}