// sign_up_screen.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../Constants/colors.dart';
import '../../Widgets/custombtn.dart';
import '../../Widgets/customtextfield.dart';
import '../../Widgets/detailstext1.dart';
import '../../commonwidgets/botttommnavigationbar.dart';
import 'AuthWidgets/auth_tab.dart';
import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen>
    with SingleTickerProviderStateMixin {
  final _emailController = TextEditingController();
  final _prenomController = TextEditingController();
  final _nomController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _secureStorage = const FlutterSecureStorage();

  bool _rememberMe = false;
  bool _isLoading = false;
  String? _errorMessage;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // -> CHANGE THIS if needed (emulator vs device)
  static const String backendBase = 'http://10.0.2.2:8081';

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _slideAnimation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _prenomController.dispose();
    _nomController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _errorMessage = null;
    });

    final email = _emailController.text.trim();
    final prenom = _prenomController.text.trim();
    final nom = _nomController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (email.isEmpty || prenom.isEmpty || nom.isEmpty) {
      setState(() => _errorMessage = 'Tous les champs sont obligatoires');
      return;
    }
    if (password.isEmpty) {
      setState(() => _errorMessage = 'Mot de passe obligatoire');
      return;
    }
    if (password != confirmPassword) {
      setState(() => _errorMessage = 'Les mots de passe ne correspondent pas');
      return;
    }

    setState(() => _isLoading = true);

    try {
      final uri = Uri.parse('$backendBase/api/auth/inscription');
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "email": email,
          "motDePasse": password,
          "prenom": prenom,
          "nom": nom,
          "role": "PATIENT" // par défaut PATIENT; adapte si tu veux dropdown
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Inscription OK -> rediriger vers Login (ne pas loguer automatiquement)
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      } else {
        // backend renvoie { "message": "..." } en cas d'erreur selon ton controller
        String message = 'Erreur inconnue';
        try {
          final body = jsonDecode(response.body);
          if (body is Map && body['message'] != null) message = body['message'];
        } catch (_) {}
        setState(() => _errorMessage = 'Inscription échouée: $message');
      }
    } catch (e) {
      setState(() => _errorMessage = 'Erreur réseau : $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // background
          Container(
            width: double.infinity,
            color: AppColors.buttonColor,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 100),
                  Text1(
                    text1: 'Pregnancy Tracking App',
                    color: Colors.white,
                    size: 32,
                  ),
                ],
              ),
            ),
          ),
          // form
          Positioned.fill(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SlideTransition(
                position: _slideAnimation,
                child: Container(
                  height: MediaQuery.of(context).size.height * 0.75,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          const Text1(
                            text1: 'SignUp',
                            size: 24,
                            color: AppColors.buttonColor,
                          ),
                          const SizedBox(height: 20),
                          CustomTextField(
                            controller: _emailController,
                            label: 'Email',
                            icon: Icons.email,
                          ),
                          CustomTextField(
                            controller: _prenomController,
                            label: 'Prénom',
                            icon: Icons.person,
                          ),
                          CustomTextField(
                            controller: _nomController,
                            label: 'Nom',
                            icon: Icons.person_outline,
                          ),
                          CustomTextField(
                            controller: _passwordController,
                            label: 'Mot de passe',
                            icon: Icons.lock,
                            icon2: Icons.visibility,
                            obscureText: true,
                          ),
                          CustomTextField(
                            controller: _confirmPasswordController,
                            label: 'Confirmer mot de passe',
                            icon: Icons.lock,
                            icon2: Icons.visibility,
                            obscureText: true,
                          ),
                          const SizedBox(height: 5),
                          Row(
                            children: [
                              Checkbox(
                                value: _rememberMe,
                                onChanged: (value) {
                                  setState(() => _rememberMe = value!);
                                },
                                activeColor: const Color(0xFF008FD5),
                              ),
                              const Text('Remember me'),
                            ],
                          ),
                          if (_errorMessage != null) ...[
                            Text(
                              _errorMessage!,
                              style: const TextStyle(color: Colors.red),
                            ),
                            const SizedBox(height: 10),
                          ],
                          _isLoading
                              ? const CircularProgressIndicator()
                              : CustomButton(text: 'Signup', onTap: _submit),
                          const SizedBox(height: 20),
                          const Text('or continue with'),
                          const SizedBox(height: 20),
                          const Row(
                            children: [
                              AuthTab(
                                image: 'images/icons8-facebook-48.png',
                                text: 'Facebook',
                              ),
                              SizedBox(width: 12),
                              AuthTab(
                                image: 'images/icons8-google-48.png',
                                text: 'Google',
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text("Already have an account? "),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                            const LoginScreen()),
                                  );
                                },
                                child: const Text(
                                  'Login',
                                  style: TextStyle(
                                    color: Color(0xFF1A73E8),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
