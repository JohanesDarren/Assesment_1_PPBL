import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'hive_service.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text("Vault Settings", style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF6366F1),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("VAULT STATISTICS", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2)),
            const SizedBox(height: 16),
            
            // 3. [API] ValueListenableBuilder - Reaktif terhadap perubahan data
            ValueListenableBuilder(
              valueListenable: HiveService.box.listenable(),
              builder: (context, Box box, _) {
                final bool isEmpty = box.isEmpty;
                return Column(
                  children: [
                    _buildStatCard(
                      "Total Items",
                      "${box.length}",
                      Icons.inventory_2_rounded,
                      isEmpty ? Colors.grey : Colors.indigo,
                    ),
                    const SizedBox(height: 12),
                    // Indikator status tambahan yang reaktif
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                      decoration: BoxDecoration(
                        color: isEmpty ? Colors.orange.withOpacity(0.1) : Colors.green.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isEmpty ? Icons.info_outline : Icons.check_circle_outline,
                            size: 16,
                            color: isEmpty ? Colors.orange : Colors.green,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            isEmpty ? "Vault is empty - Add some gems!" : "Vault is active and secured",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: isEmpty ? Colors.orange : Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
            
            const SizedBox(height: 32),
            const Text("PREFERENCES", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2)),
            const SizedBox(height: 16),
            _buildSettingTile("Auto-Backup", "Backup your vault to cloud", Icons.cloud_upload_outlined, true),
            _buildSettingTile("Dark Mode", "Toggle application theme", Icons.dark_mode_outlined, false),
            _buildSettingTile("Security Lock", "Fingerprint or PIN", Icons.lock_outline_rounded, true),
            
            const SizedBox(height: 40),
            Center(
              child: Text(
                "VividVault v1.0.0\nAssessment 1 - PPBL",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10)),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 30),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
              Text(value, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSettingTile(String title, String subtitle, IconData icon, bool enabled) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF6366F1)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
        trailing: Switch(
          value: enabled,
          onChanged: (val) {},
          activeColor: const Color(0xFF6366F1),
        ),
      ),
    );
  }
}
