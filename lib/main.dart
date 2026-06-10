import 'package:flutter/material.dart';
import 'package:sport/screens/details_screen.dart';
import 'package:sport/screens/home_screen.dart';
import 'package:sport/screens/intro_screen.dart';
import 'package:sport/screens/sign_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sport Shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/intro',
      routes: {
        '/sign': (context) => const SignInScreen(),
        '/intro': (context) => const IntroScreen(),
        '/home': (context) => const HomeScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == DetailsScreen.routeName && settings.arguments is Map<String, dynamic>) {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => DetailsScreen(product: args['product']),
          );
        }
        return null;
      },
    );
  }
}

