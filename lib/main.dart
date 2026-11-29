import 'package:material_ui/material_ui.dart';
import 'package:flutter_app/pages/home.dart';

void main(){
  runApp(const MyApp() 
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        scaffoldBackgroundColor: const Color.fromARGB(255, 230, 230, 230),
      ),
    
    home: const HomePage(),
    );
  }
}