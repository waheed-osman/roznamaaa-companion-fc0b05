import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/prayer_record.dart';

class AppProvider extends ChangeNotifier {
  int _currentNavIndex = 5; // Start on Calendar (الروزنامة)
  int get currentNavIndex => _currentNavIndex;

  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  int _tasbihCount = 0;
  int get tasbihCount => _tasbihCount;

  List<PrayerRecord> _prayers = [
    PrayerRecord(prayerName: 'الفجر'),
    PrayerRecord(prayerName: 'الظهر'),
    PrayerRecord(prayerName: 'العصر'),
    PrayerRecord(prayerName: 'المغرب'),
    PrayerRecord(prayerName: 'العشاء'),
  ];
  List<PrayerRecord> get prayers => _prayers;

  List<String> _shoppingItems = ['تمر عجوة', 'حليب طازج', 'خبز أسمر', 'تفاح أحمر'];
  List<String> get shoppingItems => _shoppingItems;

  AppProvider() {
    _loadPrefs();
  }

  void setNavIndex(int index) {
    _currentNavIndex = index;
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    _savePrefs();
    notifyListeners();
  }

  void incrementTasbih() {
    _tasbihCount++;
    notifyListeners();
  }

  void resetTasbih() {
    _tasbihCount = 0;
    notifyListeners();
  }

  void updatePrayer(int index, {bool? inMosque, bool? jamaah, bool? onTime, bool? qada}) {
    final p = _prayers[index];
    if (inMosque != null) p.inMosque = inMosque;
    if (jamaah != null) p.jamaah = jamaah;
    if (onTime != null) p.onTime = onTime;
    if (qada != null) p.qada = qada;
    _savePrayers();
    notifyListeners();
  }

  void addShoppingItem(String item) {
    if (item.trim().isEmpty) return;
    _shoppingItems.add(item.trim());
    _saveShopping();
    notifyListeners();
  }

  void removeShoppingItem(int index) {
    _shoppingItems.removeAt(index);
    _saveShopping();
    notifyListeners();
  }

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    _tasbihCount = prefs.getInt('tasbihCount') ?? 0;
    
    final prayersStr = prefs.getString('prayersData');
    if (prayersStr != null) {
      try {
        final list = jsonDecode(prayersStr) as List;
        _prayers = list.map((e) => PrayerRecord.fromJson(e)).toList();
      } catch (_) {}
    }

    final shoppingStr = prefs.getString('shoppingData');
    if (shoppingStr != null) {
      try {
        _shoppingItems = List<String>.from(jsonDecode(shoppingStr));
      } catch (_) {}
    }
    notifyListeners();
  }

  Future<void> _savePrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
    await prefs.setInt('tasbihCount', _tasbihCount);
  }

  Future<void> _savePrayers() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('prayersData', jsonEncode(_prayers.map((e) => e.toJson()).toList()));
  }

  Future<void> _saveShopping() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('shoppingData', jsonEncode(_shoppingItems));
  }
}
