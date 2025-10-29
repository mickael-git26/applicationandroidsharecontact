import 'dart:convert'; // AJOUT DE CET IMPORT

// Utilitaires pour la gestion des QR Codes
class QrCodeUtils {
  static bool isValidContactJson(String jsonString) {
    try {
      final Map<String, dynamic> data = json.decode(jsonString); // json EST MAINTENANT IMPORTÉ
      return data.containsKey('nom') &&
          data.containsKey('prenom') &&
          data.containsKey('email') &&
          data.containsKey('telephone');
    } catch (e) {
      return false;
    }
  }

  // Méthode utilitaire pour formater les données du contact en JSON
  static String formatContactToJson({
    required String nom,
    required String prenom,
    required String email,
    required String pays,
    required String indicatif,
    required String telephone,
    required String dateNaissance,
    String? note,
    String? photoPath,
  }) {
    final Map<String, dynamic> contactMap = {
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'pays': pays,
      'indicatif': indicatif,
      'telephone': telephone,
      'dateNaissance': dateNaissance,
      'note': note ?? '',
      'photoPath': photoPath ?? '',
      'timestamp': DateTime.now().toIso8601String(),
    };
    
    return json.encode(contactMap);
  }

  // Méthode pour parser le JSON en map
  static Map<String, dynamic>? parseContactJson(String jsonString) {
    try {
      return json.decode(jsonString);
    } catch (e) {
      return null;
    }
  }
}