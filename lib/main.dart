import 'package:flutter/material.dart';
import 'package:supabase_auth/pages/Account_page.dart';
import 'package:supabase_auth/pages/login_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main()async {
  await Supabase.initialize(
    url: 'https://esjdczlkqtpvuayvgcrq.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVzamRjemxrcXRwdnVheXZnY3JxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTU3Nzc5NTEsImV4cCI6MjA3MTM1Mzk1MX0.vKbc6CWBrnpAaxyeElsK1058ZcBEf_iM8F-jCBy3Dww',
    
  );
  runApp(const MyApp());
}

final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Supabase Flutter',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.green,
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.green,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.green,
          ),
        ),
      ),
      home: supabase.auth.currentSession == null
          ? const LoginPage()
          : const AccountPage(),
    );
  }
}

extension ContextExtension on BuildContext {
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError
            ? Theme.of(this).colorScheme.error
            : Theme.of(this).snackBarTheme.backgroundColor,
      ),
    );
  }
}