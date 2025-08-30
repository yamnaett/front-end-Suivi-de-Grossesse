import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pregnancytrackerapp/services/user_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pregnancy Tracker',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: const Color(0xFFF8F6F8),
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _selectedIndex = 7; // Profile is selected

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        backgroundColor: const Color(0xFFE91E63),
        foregroundColor: Colors.white,
      ),
      body: const ProfileForm(),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pregnant_woman),
            label: 'Pregnancy',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.timeline),
            label: 'Timeline',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insights),
            label: 'Insights',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.reviews),
            label: 'Reviews',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFFE91E63),
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}

class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers pour tous les champs
  final TextEditingController dateNaissanceController = TextEditingController();
  final TextEditingController poidsController = TextEditingController();
  final TextEditingController tailleController = TextEditingController();
  final TextEditingController groupeSanguinController = TextEditingController();
  final TextEditingController antecedentsFamiliauxController =
      TextEditingController();
  final TextEditingController nombreGrossessesController =
      TextEditingController();
  final TextEditingController nombreAccouchementsController =
      TextEditingController();
  final TextEditingController nombreFaussesCouchesController =
      TextEditingController();
  final TextEditingController complicationsController = TextEditingController();
  final TextEditingController contactUrgenceNomController =
      TextEditingController();
  final TextEditingController contactUrgenceTelephoneController =
      TextEditingController();
  final TextEditingController contactUrgenceRelationController =
      TextEditingController();

  bool isLoading = false;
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

      // Map the backend field names to the frontend controllers
      dateNaissanceController.text = data['date_naissance'] ?? '';
      poidsController.text = data['poids_initial']?.toString() ?? '';
      tailleController.text = data['taille']?.toString() ?? '';
      groupeSanguinController.text = data['groupe_sanguin'] ?? '';
      antecedentsFamiliauxController.text = data['antecedents_familiaux'] ?? '';
      nombreGrossessesController.text =
          data['nombre_grossesses_precedentes']?.toString() ?? '';
      nombreAccouchementsController.text =
          data['nombre_accouchements']?.toString() ?? '';
      nombreFaussesCouchesController.text =
          data['nombre_fausses_couches']?.toString() ?? '';
      complicationsController.text = data['complications_precedentes'] ?? '';
      contactUrgenceNomController.text = data['contact_urgence_nom'] ?? '';
      contactUrgenceTelephoneController.text =
          data['contact_urgence_telephone'] ?? '';
      contactUrgenceRelationController.text =
          data['contact_urgence_relation'] ?? '';
    } catch (e) {
      setState(() {
        errorMessage = "Erreur de chargement : $e";
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur de chargement : $e")),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      // Use the correct field names that match the backend expectations
      await UserService().updateUserProfile({
        'date_naissance': dateNaissanceController.text,
        'poids_initial': double.tryParse(poidsController.text) ?? 0,
        'taille': int.tryParse(tailleController.text) ?? 0,
        'groupe_sanguin': groupeSanguinController.text,
        'antecedents_familiaux': antecedentsFamiliauxController.text,
        'nombre_grossesses_precedentes':
            int.tryParse(nombreGrossessesController.text) ?? 0,
        'nombre_accouchements':
            int.tryParse(nombreAccouchementsController.text) ?? 0,
        'nombre_fausses_couches':
            int.tryParse(nombreFaussesCouchesController.text) ?? 0,
        'complications_precedentes': complicationsController.text,
        'contact_urgence_nom': contactUrgenceNomController.text,
        'contact_urgence_telephone': contactUrgenceTelephoneController.text,
        'contact_urgence_relation': contactUrgenceRelationController.text,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profil mis à jour ✅'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      setState(() {
        errorMessage = 'Erreur lors de la mise à jour : $e';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {TextInputType keyboardType = TextInputType.text,
      int maxLines = 1,
      bool isRequired = true}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: isRequired
            ? (value) {
                if (value == null || value.isEmpty)
                  return 'Ce champ est obligatoire';
                if (keyboardType == TextInputType.number &&
                    double.tryParse(value) == null) {
                  return 'Veuillez entrer un nombre valide';
                }
                return null;
              }
            : null,
      ),
    );
  }

  Widget _buildDateField(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: dateNaissanceController,
        readOnly: true,
        decoration: InputDecoration(
          labelText: 'Date de naissance',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          filled: true,
          fillColor: Colors.white,
          suffixIcon: const Icon(Icons.calendar_today),
        ),
        onTap: () async {
          final DateTime? picked = await showDatePicker(
            context: context,
            initialDate: DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime.now(),
            builder: (context, child) {
              return Theme(
                data: Theme.of(context).copyWith(
                  colorScheme: const ColorScheme.light(
                    primary: Color(0xFFE91E63),
                    onPrimary: Colors.white,
                    onSurface: Colors.black,
                  ),
                  textButtonTheme: TextButtonThemeData(
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFFE91E63),
                    ),
                  ),
                ),
                child: child!,
              );
            },
          );
          if (picked != null) {
            setState(() {
              dateNaissanceController.text =
                  DateFormat('yyyy-MM-dd').format(picked);
            });
          }
        },
        validator: (value) {
          if (value == null || value.isEmpty) return 'Ce champ est obligatoire';
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFE91E63)),
                ),
                SizedBox(height: 16),
                Text('Chargement en cours...'),
              ],
            ),
          )
        : SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (errorMessage != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red),
                      ),
                      child: Text(
                        errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Informations Personnelles',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE91E63),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildDateField(context),
                          _buildTextField('Poids (kg)', poidsController,
                              keyboardType: TextInputType.number),
                          _buildTextField('Taille (cm)', tailleController,
                              keyboardType: TextInputType.number),
                          _buildTextField(
                              'Groupe sanguin', groupeSanguinController),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Antécédents Médicaux',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE91E63),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildTextField('Antécédents familiaux',
                              antecedentsFamiliauxController,
                              maxLines: 3, isRequired: false),
                          _buildTextField('Nombre de grossesses précédentes',
                              nombreGrossessesController,
                              keyboardType: TextInputType.number),
                          _buildTextField('Nombre d\'accouchements',
                              nombreAccouchementsController,
                              keyboardType: TextInputType.number),
                          _buildTextField('Nombre de fausses couches',
                              nombreFaussesCouchesController,
                              keyboardType: TextInputType.number),
                          _buildTextField('Complications précédentes',
                              complicationsController,
                              maxLines: 3, isRequired: false),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Contact d\'Urgence',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFE91E63),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildTextField('Nom du contact urgence',
                              contactUrgenceNomController,
                              isRequired: false),
                          _buildTextField('Téléphone du contact urgence',
                              contactUrgenceTelephoneController,
                              keyboardType: TextInputType.phone,
                              isRequired: false),
                          _buildTextField('Relation avec contact urgence',
                              contactUrgenceRelationController,
                              isRequired: false),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _saveProfile,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE91E63),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                    child: const Text(
                      'Enregistrer les modifications',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          );
  }
}
