import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// -------------------------------
// 1. APP STATE using Provider
// -------------------------------
class ThemeModel with ChangeNotifier {
  bool _isDark = false;

  bool get isDark => _isDark;

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners(); // notify widgets to rebuild
  }
}

// -------------------------------
// 2. MAIN FUNCTION
// -------------------------------
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeModel(),
      child: const MyApp(),
    ),
  );
}

// -------------------------------
// 3. ROOT WIDGET
// -------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);

    return MaterialApp(
      title: 'Ephemeral vs App State',
      theme: themeModel.isDark ? ThemeData.dark() : ThemeData.light(),
      home: const MyHomePage(),
    );
  }
}

// -------------------------------
// 4. HOME PAGE (Ephemeral State)
// -------------------------------
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0; // Ephemeral State

  void _incrementCounter() {
    setState(() {
      _counter++; // Only affects this widget
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeModel = Provider.of<ThemeModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ephemeral vs App State'),
        actions: [
          Switch(
            value: themeModel.isDark,
            onChanged: (value) {
              themeModel.toggleTheme(); // App State change
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Ephemeral State Example:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            const Text('App State Example:'),
            Text(
              themeModel.isDark ? 'Dark Mode ON' : 'Light Mode ON',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter, // Local state management
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
