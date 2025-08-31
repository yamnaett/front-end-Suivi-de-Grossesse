import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/services/user_service.dart';

class ProfileViewScreen extends StatefulWidget {
  const ProfileViewScreen({super.key});

  @override
  State<ProfileViewScreen> createState() => _ProfileViewScreenState();
}

class _ProfileViewScreenState extends State<ProfileViewScreen> {
  Map<String, dynamic> userProfile = {};
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final data = await UserService().getUserProfile();
      setState(() {
        userProfile = data;
      });
    } catch (e) {
      setState(() {
        errorMessage = "Erreur de chargement : $e";
      });
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Profil'),
        backgroundColor: const Color(0xFFE91E63),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadProfile,
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(child: Text(errorMessage!))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildProfileSection(
                        title: 'Informations Personnelles',
                        children: [
                          _buildInfoItem('Date de naissance',
                              userProfile['date_naissance'] ?? 'Non renseigné'),
                          _buildInfoItem(
                              'Poids',
                              userProfile['poids_initial'] != null
                                  ? '${userProfile['poids_initial']} kg'
                                  : 'Non renseigné'),
                          _buildInfoItem(
                              'Taille',
                              userProfile['taille'] != null
                                  ? '${userProfile['taille']} cm'
                                  : 'Non renseigné'),
                          _buildInfoItem('Groupe sanguin',
                              userProfile['groupe_sanguin'] ?? 'Non renseigné'),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildProfileSection(
                        title: 'Antécédents Médicaux',
                        children: [
                          _buildInfoItem(
                              'Antécédents familiaux',
                              userProfile['antecedents_familiaux']
                                          ?.isNotEmpty ==
                                      true
                                  ? userProfile['antecedents_familiaux']
                                  : 'Non renseigné',
                              isMultiline: true),
                          _buildInfoItem(
                              'Nombre de grossesses',
                              userProfile['nombre_grossesses_precedentes']
                                      ?.toString() ??
                                  '0'),
                          _buildInfoItem(
                              'Nombre d\'accouchements',
                              userProfile['nombre_accouchements']?.toString() ??
                                  '0'),
                          _buildInfoItem(
                              'Nombre de fausses couches',
                              userProfile['nombre_fausses_couches']
                                      ?.toString() ??
                                  '0'),
                          _buildInfoItem(
                              'Complications précédentes',
                              userProfile['complications_precedentes']
                                          ?.isNotEmpty ==
                                      true
                                  ? userProfile['complications_precedentes']
                                  : 'Non renseigné',
                              isMultiline: true),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildProfileSection(
                        title: 'Contact d\'Urgence',
                        children: [
                          _buildInfoItem(
                              'Nom',
                              userProfile['contact_urgence_nom'] ??
                                  'Non renseigné'),
                          _buildInfoItem(
                              'Téléphone',
                              userProfile['contact_urgence_telephone'] ??
                                  'Non renseigné'),
                          _buildInfoItem(
                              'Relation',
                              userProfile['contact_urgence_relation'] ??
                                  'Non renseigné'),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Center(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE91E63),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 12),
                          ),
                          child: const Text('Retour'),
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }

  Widget _buildProfileSection(
      {required String title, required List<Widget> children}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFFE91E63),
              ),
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value,
      {bool isMultiline = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          isMultiline
              ? Text(
                  value,
                  style: const TextStyle(fontSize: 16),
                )
              : Text(
                  value,
                  style: const TextStyle(fontSize: 16),
                ),
          const Divider(),
        ],
      ),
    );
  }
}
