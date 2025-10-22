import 'package:flutter/material.dart';
import 'package:fluttersupabase/auth_gate.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const supabaseUrl = "https://xgjkhekfyjtcfemfzznv.supabase.co";
  const supabaseAnonKey =
      "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InhnamtoZWtmeWp0Y2ZlbWZ6em52Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjEwODIzOTcsImV4cCI6MjA3NjY1ODM5N30.JiE9zd4_8axgyFKdCM2WxUEpKyoBZuwvCbSJT-NGfW4";

  await Supabase.initialize(
    url: supabaseUrl,
    anonKey: supabaseAnonKey,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Supabase Auth Demo",
      home: AuthGate(),
    );
  }
}




