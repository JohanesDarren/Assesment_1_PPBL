import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String boxName = 'gemsBox';
  static Box get box => Hive.box(boxName);

 
  static void simpanDenganKey(String key, String value) {
    box.put(key, value);
  }

  static String ambilData(String key) {
    return box.get(key, defaultValue: 'Data tidak ditemukan');
  }

  static void tambahCepat(String value) {
    box.add(value);
  }

  static void editPadaIndex(int index, String newValue) {
    box.putAt(index, newValue);
  }

  static void hapusPadaIndex(int index) {
    box.deleteAt(index);
  }

  static void hapusBerdasarkanKey(dynamic key) {
    box.delete(key);
  }

  static void hapusSemua() {
    box.clear();
  }


  // API Tambahan untuk fituur aplikasi
  static bool cekKunci(String key) => box.containsKey(key);
  static int totalData() => box.length;
}
