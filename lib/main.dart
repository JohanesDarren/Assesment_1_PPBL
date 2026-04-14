import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'home.dart';
import 'settings.dart';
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
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MainNavigation(title: 'Flutter Demo Home Page'),
    );
  }
}

class MainNavigation extends StatefulWidget {
  final String title;
  const MainNavigation({super.key, required this.title});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const SettingsPage())),
            icon: const Icon(Icons.settings),
          )
        ],
      ),
      body: const Home(title: 'Vault'),
      floatingActionButton: FloatingActionButton(
        onPressed: () => HiveService.tambahCepat("Data #${HiveService.totalData() + 1}"),
        tooltip: 'Add Data',
        child: const Icon(Icons.add),
      ),
    );
  }
}




