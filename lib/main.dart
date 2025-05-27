import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:gradify/mainpage.dart';
import 'package:gradify/Register.dart';
import 'package:gradify/sign_in.dart';
import 'package:gradify/Calculator.dart';
import 'package:gradify/Search.dart';
import 'package:gradify/calendar.dart';
import 'package:gradify/note.dart';
import 'package:gradify/timer.dart';
import 'package:gradify/todolist.dart';
import 'myhomepage.dart';

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://krudbnnofhwzzohldsmb.supabase.co",
    anonKey:
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImtydWRibm5vZmh3enpvaGxkc21iIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDEzNzE5MjksImV4cCI6MjA1Njk0NzkyOX0.97VrlIN7FVUkk8hz5ZVlQ4UaPfSLunzZDLkQngsdvLw",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorObservers: [routeObserver],
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: StreamBuilder<AuthState>(
          stream: Supabase.instance.client.auth.onAuthStateChange,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }
            if (snapshot.hasError){
              return Scaffold(
                body: Center(
                  child: Text('Error: ${snapshot.error}'),
                ),
              );
            }
            if (snapshot.hasData){
              final session = snapshot.data?.session;
              if (session != null) {
                return const MyHomePage();
              } else {
                return const Welcome();
              }
            }
            return const Welcome();
          }),
      routes: {
        'MyHomePage': (context) => const MyHomePage(),
        'timer': (context) => const Timer(),
        'Calculator': (context) => const Calculator(),
        'ToDoList': (context) => const Todolist(),
        'Note': (context) => const Note(),
        'Calendar': (context) => const Calendar(),
        'Search': (context) => const Search(),
        'Register': (context) => const Register(),
        'SignIn': (context) => const SignIn(),
        'Welcome': (context) => const Welcome(),
      },
    );
  }
}