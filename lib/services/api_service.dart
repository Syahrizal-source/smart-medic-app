import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/users.dart';
import '../models/medicine.dart';
import '../models/prescription.dart';

class ApiService {
  // IP komputer lokal, ganti sesuai jaringan kamu
  static const String _localIp = '192.168.100.6';

  // Base URL otomatis
  static final String baseUrl = 'http://$_localIp/smart-medic-backend/api';

  // ================== USERS ==================
  Future<List<User>> getUsers() async {
    final res = await http.get(Uri.parse('$baseUrl/users.php'));
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.map((e) => User.fromJson(e)).toList();
    }
    throw Exception('Failed to load users');
  }

  Future<Map<String, dynamic>> login(Map<String, dynamic> body) async {
    final res = await http.post(
      Uri.parse('$baseUrl/users.php?action=login'),
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );
    return jsonDecode(res.body);
  }

  Future<Map<String, dynamic>> register(Map<String, dynamic> body) async {
    final res = await http.post(
      Uri.parse('$baseUrl/users.php?action=register'),
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );
    return jsonDecode(res.body);
  }

  // ================== MEDICINES ==================
  Future<List<Medicine>> getMedicines() async {
    final res = await http.get(Uri.parse('$baseUrl/medicines.php'));
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.map((e) => Medicine.fromJson(e)).toList();
    }
    throw Exception('Failed to load medicines');
  }

  Future<void> addMedicine(Map<String, dynamic> body) async {
    await http.post(
      Uri.parse('$baseUrl/medicines.php'),
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );
  }

  Future<void> updateMedicine(Map<String, dynamic> body) async {
    await http.put(
      Uri.parse('$baseUrl/medicines.php'),
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );
  }

  Future<void> deleteMedicine(int id) async {
    await http.delete(
      Uri.parse('$baseUrl/medicines.php'),
      body: jsonEncode({'id': id}),
      headers: {'Content-Type': 'application/json'},
    );
  }

  // ================== PRESCRIPTIONS ==================
  Future<List<Prescription>> getPrescriptions() async {
    final res = await http.get(Uri.parse('$baseUrl/prescriptions.php'));
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.map((e) => Prescription.fromJson(e)).toList();
    }
    throw Exception('Failed to load prescriptions');
  }

  Future<void> addPrescription(Map<String, dynamic> body) async {
    await http.post(
      Uri.parse('$baseUrl/prescriptions.php'),
      body: jsonEncode(body),
      headers: {'Content-Type': 'application/json'},
    );
  }
}
