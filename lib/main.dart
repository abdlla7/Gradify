import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:gradify/config/env_config.dart';
import 'package:gradify/mainpage.dart';
import 'package:gradify/Register.dart';
import 'package:gradify/sign_in.dart';
import 'package:gradify/calculator.dart';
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

  final isConfigured = EnvConfig.isSupabaseConfigured;
  if (isConfigured) {
    await Supabase.initialize(
      url: EnvConfig.supabaseUrl,
      anonKey: EnvConfig.supabaseAnonKey,
    );
  }

  runApp(MyApp(supabaseConfigured: isConfigured));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.supabaseConfigured = true});

  final bool supabaseConfigured;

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
      home: supabaseConfigured
          ? StreamBuilder<AuthState>(
              stream: Supabase.instance.client.auth.onAuthStateChange,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Scaffold(
                    body: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }
                if (snapshot.hasError) {
                  return Scaffold(
                    body: Center(
                      child: Text('Error: ${snapshot.error}'),
                    ),
                  );
                }
                if (snapshot.hasData) {
                  final session = snapshot.data?.session;
                  if (session != null) {
                    return const MyHomePage();
                  } else {
                    return const Welcome();
                  }
                }
                return const Welcome();
              },
            )
          : const _MissingConfigScreen(),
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

class _MissingConfigScreen extends StatelessWidget {
  const _MissingConfigScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Supabase configuration is missing. '
            'Run with --dart-define=SUPABASE_URL=... '
            'and --dart-define=SUPABASE_ANON_KEY=...',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}