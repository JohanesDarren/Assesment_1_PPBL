import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'hive_service.dart';

class Home extends StatefulWidget {
  final String title;
  const Home({super.key, required this.title});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _keyController = TextEditingController();
  final TextEditingController _valueController = TextEditingController();

  @override
  void dispose() {
    _keyController.dispose();
    _valueController.dispose();
    super.dispose();
  }

  void _onSave() {
    if (_keyController.text.isNotEmpty && _valueController.text.isNotEmpty) {
      HiveService.simpanDenganKey(_keyController.text, _valueController.text);
      _keyController.clear();
      _valueController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        // Bagian Input Manual
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _keyController,
                decoration: const InputDecoration(
                  labelText: 'Key',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _valueController,
                decoration: const InputDecoration(
                  labelText: 'Value',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _onSave,
                  child: const Text('SAVE DATA'),
                ),
              ),
            ],
          ),
        ),
        const Divider(),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: Text('Stored Items:', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        Expanded(
          child: ValueListenableBuilder(
            valueListenable: HiveService.box.listenable(), // API pada box.listenable()
            builder: (context, Box box, _) {
              if (box.isEmpty) return const Center(child: Text("Vault is empty."));

              return ListView.builder(
                itemCount: box.length,
                itemBuilder: (context, index) {
                  final key = box.keyAt(index);
                  final value = box.getAt(index);
                  return ListTile(
                    leading: const Icon(Icons.data_usage),
                    title: Text(key.toString()),
                    subtitle: Text(value.toString()),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.grey),
                      onPressed: () => HiveService.hapusPadaIndex(index),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}




