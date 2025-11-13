import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:weather/screens/home_screen.dart';

void main() async {
  // Inisialisasi binding & locale data untuk format tanggal
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins', // tetap gunakan font bawaan sistem
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}
