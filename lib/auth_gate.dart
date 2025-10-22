import 'package:flutter/material.dart';
import 'package:fluttersupabase/home_page.dart';
import 'package:fluttersupabase/sign_in_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {

    final supabase = Supabase.instance.client;
    final initialSesion = supabase.auth.currentSession;

    return StreamBuilder<AuthState>(
      initialData: initialSesion != null 
        ? AuthState(AuthChangeEvent.signedIn, initialSesion)
        : AuthState(AuthChangeEvent.signedOut, null),
        stream: supabase.auth.onAuthStateChange,
        builder: (context, snapshot) {
          final session = snapshot.data?.session;
          if(session == null) return SignInPage();
          return HomePage();
        },
    );
  }
}
