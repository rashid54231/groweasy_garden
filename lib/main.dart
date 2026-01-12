import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/home_screen.dart';  // Import home screen

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Yahan apna Supabase URL aur Anon Key daal do
  await Supabase.initialize(
    url: 'https://wfczreizzherxoduirxv.supabase.co',        // Example: https://xyz.supabase.co
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6IndmY3pyZWl6emhlcnhvZHVpcnh2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjcyNTk5NDQsImV4cCI6MjA4MjgzNTk0NH0.W8HCz3kHWdp1xQqg93gjz2-E6Jhtc-EGaBLX8rYVyiY',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GrowEasy Garden',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.lightGreen[50],
        useMaterial3: true,
      ),
      home: const HomeScreen(),  // Direct home screen pe jaayega
      debugShowCheckedModeBanner: false,
    );
  }
}