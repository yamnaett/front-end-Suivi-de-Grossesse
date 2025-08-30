import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class UserService {
  final String baseUrl = 'http://10.0.2.2:8081/api/profil-patient';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  /// Enregistrer le token JWT
  Future<void> saveToken(String token) async {
    await _storage.write(key: 'jwt_token', value: token);
  }

  /// Récupérer le token JWT
  Future<String?> getToken() async {
    return await _storage.read(key: 'jwt_token');
  }

  /// Supprimer le token JWT
  Future<void> deleteToken() async {
    await _storage.delete(key: 'jwt_token');
  }

  /// En-têtes avec Authorization
  Future<Map<String, String>> _getHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  /// Vérifier si le profil existe
  Future<bool> profileExists() async {
    final response = await http.get(Uri.parse('$baseUrl/me/existe'),
        headers: await _getHeaders());

    if (response.statusCode == 200) {
      final body = json.decode(response.body);
      return body['profilExiste'];
    } else {
      throw Exception("Erreur lors de la vérification du profil");
    }
  }

  /// Récupérer le profil
  Future<Map<String, dynamic>> getUserProfile() async {
    final response =
        await http.get(Uri.parse('$baseUrl/me'), headers: await _getHeaders());

    if (response.statusCode == 200) {
      final body = json.decode(response.body);
      return body['profil'] ?? {};
    } else {
      throw Exception("Erreur de récupération du profil");
    }
  }

  /// Créer un profil
  Future<void> createUserProfile(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: await _getHeaders(),
      body: json.encode(data),
    );

    if (response.statusCode != 201) {
      throw Exception("Erreur lors de la création du profil");
    }
  }

  /// Mettre à jour le profil
  Future<void> updateUserProfile(Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse(baseUrl),
      headers: await _getHeaders(),
      body: json.encode(data),
    );

    if (response.statusCode != 200) {
      throw Exception("Erreur de mise à jour du profil");
    }
  }

  /// Supprimer le profil
  Future<void> deleteUserProfile() async {
    final response =
        await http.delete(Uri.parse(baseUrl), headers: await _getHeaders());

    if (response.statusCode != 204) {
      throw Exception("Erreur lors de la suppression du profil");
    }
  }

  /// Connexion pour récupérer le token JWT
  Future<void> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('http://10.0.2.2:8081/api/auth/connexion'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'email': email, 'motDePasse': password}),
    );

    if (response.statusCode == 200) {
      final body = json.decode(response.body);
      await saveToken(body['token']); // stocker le JWT
    } else {
      throw Exception("Échec de la connexion");
    }
  }
}
