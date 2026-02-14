import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:librarystore/firebase_options.dart';
import 'package:librarystore/homepage_feature/presentation/pages/mainpage.dart';
import 'package:librarystore/selectrole.dart';
import 'package:librarystore/splas_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

final GoRouter _goRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => SplasScreen()),
    GoRoute(path: '/select', builder: (context, state) => Selectrole()),
    GoRoute(path: '/home', builder: (context, state) => Mainpage()),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _goRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
