import 'package:flutter/material.dart';
import '../views/Authentication/login_screen.dart';
import '../views/Authentication/signup_screen.dart';
import '../commonwidgets/botttommnavigationbar.dart';
import '../rendezvous/rendezvous_page.dart';

class AppRoutes {
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String rendezvous = '/rendezvous';

  // Une seule map pour toutes les routes
  static final Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginScreen(),
    signup: (context) => const SignUpScreen(),
    home: (context) => const BottomNavBarScreen(),
    rendezvous: (context) => const RendezVousPage(),
    // ajouter d'autres routes ici si nécessaire
  };
}
