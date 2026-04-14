import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'hive_service.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("DATABASE OVERVIEW", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.blueGrey)),
            const SizedBox(height: 16),
            ValueListenableBuilder(
              valueListenable: HiveService.box.listenable(),
              builder: (context, Box box, _) {
                return Column(
                  children: [
                    _buildSimpleStat("Total Records", "${box.length}"),
                    _buildSimpleStat("Vault Status", box.isEmpty ? "Empty" : "Active"),
                    _buildSimpleStat("Last Update", DateTime.now().toString().split('.')[0]),
                  ],
                );
              },
            ),
            const SizedBox(height: 32),
            const Text("SYSTEM", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.blueGrey)),
            const SizedBox(height: 16),
            Material(
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text("Clear All Data", style: TextStyle(color: Colors.red, fontSize: 14)),
                subtitle: const Text("Permanently delete everything from storage"),
                onTap: () => HiveService.hapusSemua(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSimpleStat(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14, color: Colors.black87)),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

