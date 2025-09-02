import 'dart:convert';
import 'package:hive/hive.dart';

class HiveStorageService {
  static const String _defaultBoxName = 'oneklik_storage';
  late Box<String> _box;

  HiveStorageService();

  /// Initialize Hive and open the storage box
  Future<void> initialize() async {
    if (!Hive.isBoxOpen(_defaultBoxName)) {
      _box = await Hive.openBox<String>(_defaultBoxName);
    } else {
      _box = Hive.box<String>(_defaultBoxName);
    }
  }

  /// Save any data type to Hive storage
  Future<bool> saveAny(String key, dynamic data) async {
    try {
      String jsonData;
      
      if (data is String) {
        jsonData = data;
      } else if (data is Map || data is List) {
        jsonData = jsonEncode(data);
      } else {
        jsonData = jsonEncode(data);
      }
      
      await _box.put(key, jsonData);
      return true;
    } catch (e) {
      print('Error saving data to Hive: $e');
      return false;
    }
  }

  /// Get data from Hive storage
  Future<dynamic> getAny(String key) async {
    try {
      final data = _box.get(key);
      if (data == null) return null;
      
      // Try to decode as JSON, if it fails return as string
      try {
        return jsonDecode(data);
      } catch (e) {
        return data;
      }
    } catch (e) {
      print('Error getting data from Hive: $e');
      return null;
    }
  }

  /// Save a list to Hive storage
  Future<bool> saveList(String key, List data) async {
    try {
      final encodedList = jsonEncode(data);
      await _box.put(key, encodedList);
      return true;
    } catch (e) {
      print('Error saving list to Hive: $e');
      return false;
    }
  }

  /// Get a list from Hive storage
  Future<List?> getList(String key) async {
    try {
      final data = _box.get(key);
      if (data == null) return null;
      
      final decodedList = jsonDecode(data);
      return decodedList is List ? decodedList : null;
    } catch (e) {
      print('Error getting list from Hive: $e');
      return null;
    }
  }

  /// Save a map/object to Hive storage
  Future<bool> saveMap(String key, Map<String, dynamic> data) async {
    try {
      final encodedMap = jsonEncode(data);
      await _box.put(key, encodedMap);
      return true;
    } catch (e) {
      print('Error saving map to Hive: $e');
      return false;
    }
  }

  /// Get a map/object from Hive storage
  Future<Map<String, dynamic>?> getMap(String key) async {
    try {
      final data = _box.get(key);
      if (data == null) return null;
      
      final decodedMap = jsonDecode(data);
      return decodedMap is Map<String, dynamic> ? decodedMap : null;
    } catch (e) {
      print('Error getting map from Hive: $e');
      return null;
    }
  }

  /// Check if a key exists in Hive storage
  Future<bool> hasKey(String key) async {
    return _box.containsKey(key);
  }

  /// Delete a specific key from Hive storage
  Future<bool> deleteKey(String key) async {
    try {
      await _box.delete(key);
      return true;
    } catch (e) {
      print('Error deleting key from Hive: $e');
      return false;
    }
  }

  /// Clear all data from Hive storage
  Future<bool> flushAll() async {
    try {
      await _box.clear();
      return true;
    } catch (e) {
      print('Error clearing Hive storage: $e');
      return false;
    }
  }

  /// Get all keys from Hive storage
  List<String> getAllKeys() {
    return _box.keys.cast<String>().toList();
  }

  /// Close the Hive box
  Future<void> close() async {
    await _box.close();
  }
}
