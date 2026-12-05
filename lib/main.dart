import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:first_laboratory_exercise/screens/home.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromRGBO(193, 211, 254, 1),
        ),
        useMaterial3: true,
      ),
      home: const MyHomePage(
        title: 'Распоред за испити',
        index: '231124',
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
