import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class DataStoreService {
  DataStoreService._();
  static final DataStoreService instance = DataStoreService._();

  static const _petsKey = 'pawcare_pets';
  static const _appointmentsKey = 'pawcare_appointments';
  static const _reportsKey = 'pawcare_symptom_reports';

  Future<List<Map<String, dynamic>>> loadList(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  Future<void> saveList(String key, List<Map<String, dynamic>> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode(items));
  }

  Future<List<Map<String, dynamic>>> loadPets() => loadList(_petsKey);
  Future<void> savePets(List<Map<String, dynamic>> pets) =>
      saveList(_petsKey, pets);

  Future<List<Map<String, dynamic>>> loadAppointments() =>
      loadList(_appointmentsKey);
  Future<void> saveAppointments(List<Map<String, dynamic>> appointments) =>
      saveList(_appointmentsKey, appointments);

  Future<List<Map<String, dynamic>>> loadReports() => loadList(_reportsKey);
  Future<void> saveReports(List<Map<String, dynamic>> reports) =>
      saveList(_reportsKey, reports);
}
