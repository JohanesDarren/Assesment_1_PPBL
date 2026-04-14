import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  // Nama box yang digunakan di aplikasi
  static const String boxName = 'gemsBox';

  // Mendapatkan instance box yang sudah dibuka
  static Box get box => Hive.box(boxName);

  // --- 10 API CALLS FOR ASSESSMENT ---

  // 1. [API] Hive.initFlutter() -> Dilakukan di main.dart
  // 2. [API] Hive.openBox() -> Dilakukan di main.dart

  // 3. [API] box.put(key, value) - Menyimpan data dengan key spesifik
  static void simpanDenganKey(String key, String value) {
    box.put(key, value);
  }

  // 4. [API] box.get(key) - Mengambil data berdasarkan key
  static String ambilData(String key) {
    return box.get(key, defaultValue: 'Data tidak ditemukan');
  }

  // 5. [API] box.add(value) - Menambah data dengan key otomatis (auto-increment)
  static void tambahCepat(String value) {
    box.add(value);
  }

  // 6. [API] box.putAt(index, value) - Mengubah data pada urutan/index tertentu
  static void editPadaIndex(int index, String newValue) {
    box.putAt(index, newValue);
  }

  // 7. [API] box.deleteAt(index) - Menghapus data pada urutan/index tertentu
  static void hapusPadaIndex(int index) {
    box.deleteAt(index);
  }

  // 8. [API] box.delete(key) - Menghapus data berdasarkan key spesifik
  static void hapusBerdasarkanKey(dynamic key) {
    box.delete(key);
  }

  // 9. [API] box.clear() - Menghapus seluruh isi data di dalam box
  static void hapusSemua() {
    box.clear();
  }

  // 10. [API] box.listenable() - Digunakan untuk memantau perubahan data secara real-time
  // Digunakan di home.dart dalam ValueListenableBuilder

  // API Tambahan untuk fungsionalitas aplikasi
  static bool cekKunci(String key) => box.containsKey(key);
  static int totalData() => box.length;
}
