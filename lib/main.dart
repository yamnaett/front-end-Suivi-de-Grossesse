import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/constants/colors.dart';
import 'package:pregnancytrackerapp/routes/app_routes.dart';
import 'package:pregnancytrackerapp/views/SplashScreen/splash_screen.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('fr_FR', null); // ou 'en_US' selon ton besoin
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'pregnancytracking',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.bgColor,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        ...AppRoutes.routes,
      },
    );
  }
}
