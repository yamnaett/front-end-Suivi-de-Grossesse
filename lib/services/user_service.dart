import 'dart:convert';
import 'package:http/http.dart' as http;

class UserService {
  final String baseUrl = 'https://tonapi.com'; // à modifier avec ton vrai lien

  Future<Map<String, dynamic>> getUserProfile() async {
    final response = await http.get(Uri.parse('$baseUrl/profile'));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Erreur de récupération du profil");
    }
  }

  Future<void> updateUserProfile(Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse('$baseUrl/profile'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );

    if (response.statusCode != 200) {
      throw Exception("Erreur de mise à jour du profil");
    }
  }
}
