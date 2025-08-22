import 'package:flutter/material.dart';
import 'package:supabase_auth/main.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  void initState(){
    super.initState();
    _redirect();
  }
  Future<void> _redirect() async {
    // Simulate a delay for splash screen
    await Future.delayed(Duration.zero);
    final session = supabase.auth.currentSession;
    if (session != null) {
      Navigator.of( context).pushReplacementNamed('/account');
    }else {
      Navigator.of(context).pushReplacementNamed('/login');}
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: CircularProgressIndicator(),),
    );
  }
}