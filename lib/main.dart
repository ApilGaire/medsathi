import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/theme.dart';
import 'services/supabase_service.dart';
import 'services/ai_service.dart';
import 'screens/home_screen.dart';
import 'screens/search_blood_screen.dart';
import 'screens/request_blood_screen.dart';
import 'screens/find_medicine_screen.dart'; 
import 'screens/ai_assistant_screen.dart';
import 'screens/alerts_screen.dart';
import 'widgets/bottom_nav_bar.dart';
import 'widgets/auth_wrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Supabase. Replace with your actual credentials.
  await Supabase.initialize(
    url: 'https://balyyelpmsodmooazprs.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJhbHl5ZWxwbXNvZG1vb2F6cHJzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzUzNjkzNTYsImV4cCI6MjA5MDk0NTM1Nn0.2DMsE1GHud619dMM8Y7yhyRPVtDiARPrwPABiI-_5Tg',
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SupabaseService()),
        ChangeNotifierProvider(create: (_) => AiService()),
      ],
      child: const MedsathiApp(),
    ),
  );
}

class MedsathiApp extends StatelessWidget {
  const MedsathiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Medsathi',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const AuthWrapper(),
    );
  }
}

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const SearchBloodScreen(),
    const RequestBloodScreen(),
    const AiAssistantScreen(),
    const AlertsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(
            index: _currentIndex,
            children: _screens,
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: CustomBottomNavBar(
              currentIndex: _currentIndex,
              onTap: (idx) {
                setState(() {
                  _currentIndex = idx;
                });
              },
            ),
          )
        ],
      ),
      // Only floating action button for medicine screen can go here if needed,
      // but we will implement it inside the individual screen using Stack or standard Scaffold FAB.
    );
  }
}
