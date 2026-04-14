import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'home.dart';
import 'hive_service.dart';

void main() async {
  // Menjamin inisialisasi binding Flutter sebelum memulai
  WidgetsFlutterBinding.ensureInitialized();

  // 1. [API] Hive.initFlutter() - Inisialisasi Hive untuk platform Flutter
  await Hive.initFlutter();

  // 2. [API] Hive.openBox() - Membuka box spesifik agar bisa diakses di seluruh aplikasi
  await Hive.openBox(HiveService.boxName);

  runApp(const VividVaultApp());
}

class VividVaultApp extends StatelessWidget {
  const VividVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VividVault (Assessment 1)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1), // Indigo
          secondary: const Color(0xFFF43F5E), // Rose
          tertiary: const Color(0xFF10B981), // Emerald
          surface: const Color(0xFFF8FAFC),
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          color: Colors.white,
        ),
      ),
      // Navigasi ke halaman utama (Home)
      home: const Home(title: 'VividVault'),
    );
  }
}

