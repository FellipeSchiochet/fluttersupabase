import 'package:flutter/material.dart';
import 'package:flutter_supabase/pages/home_page.dart';
import 'package:flutter_supabase/pages/sign_in_page.dart';
import 'package:fluttersupabase/home_page.dart';
import 'package:fluttersupabase/sign_in_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;
    final initialSession = supabase.auth.currentSession;

    return StreamBuilder<AuthState>(
      initialData: initialSession != null 
        ? AuthState(AuthChangeEvent.signedIn, initialSession)
        : AuthState(AuthChangeEvent.signedOut, null),
      stream: supabase.auth.onAuthStateChange,
      builder: (context, snapshot) {
        final session = snapshot.data?.session;
        if (session == null) return SignInPage();
        return HomePage(); 
      },
    );
  }
}