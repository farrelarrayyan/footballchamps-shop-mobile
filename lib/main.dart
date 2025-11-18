import 'package:flutter/material.dart';
import 'package:footballchamps_shop/screens/login.dart';
import 'package:pbp_django_auth/pbp_django_auth.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Provider(
      create: (_) {
        CookieRequest request = CookieRequest();
        return request;
      },
      child: MaterialApp(
        title: 'FootballChamps',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSwatch(
            brightness: Brightness.dark,
            primarySwatch: Colors.orange,
            backgroundColor: const Color(0xFF111827),
          ).copyWith(
            primary: Colors.orange[700]!,  
            secondary: const Color(0xFFFF7B00),
          ),
          appBarTheme: const AppBarTheme(
            foregroundColor: Colors.black,
            iconTheme: IconThemeData(color: Colors.black),
            actionsIconTheme: IconThemeData(color: Colors.black),
          ),
          scaffoldBackgroundColor: const Color(0xFF111827),
        ),
        home: const LoginPage(),
      ),
    );
  }
}
