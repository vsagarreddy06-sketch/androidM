import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'calculator.dart';
import 'registration.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  Future<FirebaseApp> _initializeFirebase() async {
    try {
      
      return await Firebase.initializeApp();
    } catch (e) {
      
      return await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: 'REPLACE_WITH_API_KEY',
          appId: 'REPLACE_WITH_APP_ID',
          messagingSenderId: 'REPLACE_WITH_SENDER_ID',
          projectId: 'REPLACE_WITH_PROJECT_ID',
          databaseURL: 'https://REPLACE_WITH_PROJECT_ID.firebaseio.com',
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'APP Minor',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: FutureBuilder<FirebaseApp>(
        future: _initializeFirebase(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (snapshot.hasError) {
            return Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline, size: 56, color: Colors.red),
                      const SizedBox(height: 12),
                      const Text('Initialization failed', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(snapshot.error.toString(), textAlign: TextAlign.center),
                    ],
                  ),
                ),
              ),
            );
          }

          
          return const HomePage();
        },
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    CalculatorPage(),
    RegistrationPage(),
  ];

  void _onTabSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('APP Minor')),
      body: SafeArea(child: _pages[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Calculator'),
          BottomNavigationBarItem(icon: Icon(Icons.person_add), label: 'Registration'),
        ],
        onTap: _onTabSelected,
      ),
    );
  }
}
