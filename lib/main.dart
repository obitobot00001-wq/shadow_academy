import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme.dart';
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(ShadowAcademyApp(prefs: prefs));
}

class ShadowAcademyApp extends StatelessWidget {
  const ShadowAcademyApp({super.key, required this.prefs});
  final SharedPreferences prefs;

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'SHADOW ACADEMY',
        debugShowCheckedModeBanner: false,
        theme: buildShadowTheme(),
        home: HomeScreen(prefs: prefs),
      );
}
