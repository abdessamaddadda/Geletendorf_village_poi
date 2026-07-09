import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/poi.dart';
import '../models/statistics.dart';

class ApiService {
  // Windows Desktop
  static const String baseUrl = "http://localhost:3000/api";

  // Android Emulator
  // static const String baseUrl = "http://10.0.2.2:3000/api";

  // Physical Device
  // static const String baseUrl = "http://192.168.1.100:3000/api";

  final http.Client _client = http.Client();

  Future<Map<String, dynamic>> _get(String endpoint) async {
    final response = await _client.get(
      Uri.parse("$baseUrl$endpoint"),
      headers: {"Content-Type": "application/json"},
    );

    if (response.statusCode != 200) {
      throw Exception("HTTP ${response.statusCode}: ${response.reasonPhrase}");
    }

    final json = jsonDecode(response.body);

    if (json["success"] != true) {
      throw Exception(json["message"] ?? "Unknown server error");
    }

    return json;
  }

  // ------------------------------------------------
  // Health Check
  // GET /api/health
  // ------------------------------------------------

  Future<bool> healthCheck() async {
    try {
      await _get("/health");
      return true;
    } catch (_) {
      return false;
    }
  }

  // ------------------------------------------------
  // GET /api/pois
  // ------------------------------------------------

  Future<List<POI>> getAllPOIs({int page = 1, int limit = 100}) async {
    final json = await _get("/pois?page=$page&limit=$limit");

    final List list = json["data"];

    return list.map((e) => POI.fromJson(e)).toList();
  }

  // ------------------------------------------------
  // GET /api/pois/:id
  // ------------------------------------------------

  Future<POI> getPOIById(String id) async {
    final json = await _get("/pois/$id");

    return POI.fromJson(json["data"]);
  }

  // ------------------------------------------------
  // GET /api/pois/category/:category
  // ------------------------------------------------

  Future<List<POI>> getByCategory(String category) async {
    final encoded = Uri.encodeComponent(category);

    final json = await _get("/pois/category/$encoded");

    final List list = json["data"];

    return list.map((e) => POI.fromJson(e)).toList();
  }

  // ------------------------------------------------
  // GET /api/pois/search?name=
  // ------------------------------------------------

  Future<List<POI>> searchPOIs(String keyword) async {
    if (keyword.trim().isEmpty) {
      return [];
    }

    final json = await _get(
      "/pois/search?name=${Uri.encodeQueryComponent(keyword)}",
    );

    final List list = json["data"];

    return list.map((e) => POI.fromJson(e)).toList();
  }

  // ------------------------------------------------
  // GET /api/categories
  // ------------------------------------------------

  Future<List<Category>> getCategories() async {
    final json = await _get("/categories");

    final List list = json["data"];

    return list.map((e) => Category.fromJson(e)).toList();
  }

  // ------------------------------------------------
  // GET /api/statistics
  // ------------------------------------------------

  Future<Statistics> getStatistics() async {
    final json = await _get("/statistics");

    return Statistics.fromJson(json["data"]);
  }
  

  void dispose() {
    _client.close();
  }
}
