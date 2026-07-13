import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart'; // 1. PASTIKAN IMPORT INI ADA
import 'package:form_builder_validators/form_builder_validators.dart';
import 'login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,

      // 2. LENGKAPI DELEGASI LOKALISASI DI BAWAH INI
      localizationsDelegates: [
        FormBuilderLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Menentukan bahasa default aplikasi (opsional, contoh: Indonesia)
      supportedLocales: [Locale('id', ''), Locale('en', '')],

      home: LoginScreen(),
    );
  }
}
