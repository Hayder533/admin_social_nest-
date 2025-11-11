import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/screens/admin_dashboard/analytics_screen.dart';
import '/screens/admin_dashboard/moderation_screen.dart';
import '/screens/admin_dashboard/security_screen.dart';
import '/screens/admin_dashboard/user_management_screen.dart';
import '/screens/admin_home.dart';
import '/screens/admin_login.dart';
import '/screens/admin_register.dart';
import 'auth_service.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(const AdminApp());
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AuthService(),
      child: MaterialApp(
        title: 'SocialNest Admin',
        theme: ThemeData(
          primarySwatch: Colors.red,
          primaryColor: const Color(0xFFDC2626),
          primaryColorDark: const Color(0xFFB91C1C),
          primaryColorLight: const Color(0xFFEF4444),
          scaffoldBackgroundColor: const Color(0xFF0F172A),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFFDC2626),
            secondary: Color(0xFFEA580C),
            surface: Color(0xFF1E293B),
            background: Color(0xFF0F172A),
            onPrimary: Colors.white,
            onSurface: Colors.white,
          ),
          useMaterial3: true,
          fontFamily: 'Inter',
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF1E293B),
            elevation: 0,
            centerTitle: true,
            iconTheme: IconThemeData(color: Colors.white),
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: Color(0xFFDC2626),
            foregroundColor: Colors.white,
          ),
        ),
        home: const WelcomeScreen(),
        routes: {
          '/admin/login': (context) => const AdminLoginScreen(),
          '/admin/register': (context) => const AdminRegisterScreen(),
          '/admin/home': (context) => const AdminHomeScreen(),
          '/admin/moderation': (context) => const ModerationScreen(),
          '/admin/users': (context) => const UserManagementScreen(),
          '/admin/analytics': (context) => const AnalyticsScreen(),
          '/admin/security': (context) => const SecurityScreen(),
        },
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}