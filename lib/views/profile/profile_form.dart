import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/services/user_service.dart';

class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController ageController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController medicalHistoryController =
      TextEditingController();

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      setState(() => isLoading = true);
      final data = await UserService().getUserProfile();
      ageController.text = data['age'].toString();
      weightController.text = data['weight'].toString();
      medicalHistoryController.text = data['medicalHistory'];
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur de chargement")),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> _saveProfile() async {
    try {
      await UserService().updateUserProfile({
        'age': int.parse(ageController.text),
        'weight': double.parse(weightController.text),
        'medicalHistory': medicalHistoryController.text,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Profil mis à jour')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur lors de la mise à jour')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Center(child: CircularProgressIndicator())
        : Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: ageController,
                  decoration: InputDecoration(labelText: 'Âge'),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: weightController,
                  decoration: InputDecoration(labelText: 'Poids (kg)'),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: medicalHistoryController,
                  decoration:
                      InputDecoration(labelText: 'Antécédents médicaux'),
                  maxLines: 3,
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _saveProfile,
                  child: Text('Enregistrer'),
                ),
              ],
            ),
          );
  }
}
