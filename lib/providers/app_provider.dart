import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_item.dart';

class AppProvider extends ChangeNotifier {
  int _currentIndex = 2; // Default to Islamic/Main
  int get currentIndex => _currentIndex;

  // Tasbih count
  int _tasbihCount = 0;
  int get tasbihCount => _tasbihCount;

  // Shopping list
  List<TaskItem> _shoppingList = [];
  List<TaskItem> get shoppingList => _shoppingList;

  // Prayer times notification toggles & saved city
  String _selectedCity = 'الرياض';
  String get selectedCity => _selectedCity;

  AppProvider() {
    _loadData();
  }

  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void incrementTasbih() {
    _tasbihCount++;
    _saveData();
    notifyListeners();
  }

  void resetTasbih() {
    _tasbihCount = 0;
    _saveData();
    notifyListeners();
  }

  void addShoppingItem(String title, String category) {
    _shoppingList.add(TaskItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      category: category,
    ));
    _saveData();
    notifyListeners();
  }

  void toggleShoppingItem(String id) {
    final item = _shoppingList.firstWhere((element) => element.id == id);
    item.isCompleted = !item.isCompleted;
    _saveData();
    notifyListeners();
  }

  void removeShoppingItem(String id) {
    _shoppingList.removeWhere((element) => element.id == id);
    _saveData();
    notifyListeners();
  }

  void setCity(String city) {
    _selectedCity = city;
    _saveData();
    notifyListeners();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    _tasbihCount = prefs.getInt('tasbihCount') ?? 0;
    _selectedCity = prefs.getString('selectedCity') ?? 'الرياض';

    final shoppingJson = prefs.getString('shoppingList');
    if (shoppingJson != null) {
      final List decoded = jsonDecode(shoppingJson);
      _shoppingList = decoded.map((e) => TaskItem.fromJson(e)).toList();
    } else {
      _shoppingList = [
        TaskItem(id: '1', title: 'تمر وفواكه', category: 'غذائية'),
        TaskItem(id: '2', title: 'حليب وقشطة', category: 'ألبان'),
        TaskItem(id: '3', title: 'خبز بر', category: 'مخبوزات'),
      ];
    }
    notifyListeners();
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('tasbihCount', _tasbihCount);
    await prefs.setString('selectedCity', _selectedCity);
    final shoppingJson = jsonEncode(_shoppingList.map((e) => e.toJson()).toList());
    await prefs.setString('shoppingList', shoppingJson);
  }
}
