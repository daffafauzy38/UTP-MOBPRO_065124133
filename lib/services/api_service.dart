import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe_model.dart';

class ApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Recipe>> fetchRecipes({String query = ''}) async {
    final uri = Uri.parse('$_baseUrl/search.php?s=${Uri.encodeComponent(query)}');

    try {
      final response = await http.get(uri).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final List<dynamic>? meals = data['meals'];

        if (meals == null) {
          return [];
        }

        return meals.map((item) => Recipe.fromApiJson(item)).toList();
      } else {
        throw Exception('Gagal memuat data dari server (Kode: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Tidak dapat terhubung ke server. Periksa koneksi internet Anda.');
    }
  }
}