import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screens/boot.dart';
import 'screens/home.dart';
import 'screens/register.dart';
import 'screens/login.dart';
import 'screens/forgot_password.dart';
import 'screens/verify_otp.dart';
import 'screens/reset_password.dart';
import 'screens/dashboard.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const _knownRoutes = <String>{
    '/home',
    '/register',
    '/login',
    '/forgot-password',
    '/verify-otp',
    '/reset-password',
    '/dashboard',
  };

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MZ Livreur',
      themeMode: ThemeMode.dark,
      darkTheme: AppTheme.dark(),

      // démarre toujours par Boot (évite erreur initial route sur Flutter Web)
      onGenerateInitialRoutes: (String initialRoute) {
        return [
          MaterialPageRoute(
            settings: const RouteSettings(name: '/boot'),
            builder: (_) => BootScreen(
              initialRoute: _knownRoutes.contains(initialRoute) ? initialRoute : '/home',
            ),
          ),
        ];
      },

      routes: {
        '/home': (_) => const HomeScreen(),
        '/register': (_) => const RegisterScreen(),
        '/login': (_) => const LoginScreen(),
        '/forgot-password': (_) => const ForgotPasswordScreen(),
        '/verify-otp': (_) => const VerifyOtpScreen(),
        '/reset-password': (_) => const ResetPasswordScreen(),
        '/dashboard': (_) => const DashboardScreen(),
      },

      onUnknownRoute: (_) => MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }
}