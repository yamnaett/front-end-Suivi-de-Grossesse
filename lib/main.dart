import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/constants/colors.dart';
import 'package:pregnancytrackerapp/routes/app_routes.dart';
import 'package:pregnancytrackerapp/views/SplashScreen/splash_screen.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialisation des formats de date pour le français
  await initializeDateFormatting('fr_FR', null);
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
      // Activation des localisations
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('fr'),
        Locale('en'),
      ],
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        ...AppRoutes.routes,
      },
    );
  }
}
