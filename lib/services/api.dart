import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/summary.dart';
import '../models/detail.dart';

class MealApiService {
  static const _base = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final res = await http.get(Uri.parse('$_base/categories.php'));
    if (res.statusCode != 200) throw Exception('Failed to load categories');
    final data = jsonDecode(res.body);
    final list = (data['categories'] as List?) ?? [];
    return list.map((e) => Category.fromJson(e)).toList();
  }

  Future<List<MealSummary>> fetchMealsByCategory(String category) async {
    final res = await http.get(Uri.parse('$_base/filter.php?c=$category'));
    if (res.statusCode != 200) throw Exception('Failed to load meals');
    final data = jsonDecode(res.body);
    final list = (data['meals'] as List?) ?? [];
    return list.map((e) => MealSummary.fromJson(e)).toList();
  }

  Future<List<MealSummary>> searchMeals(String query) async {
    final res = await http.get(Uri.parse('$_base/search.php?s=$query'));
    if (res.statusCode != 200) throw Exception('Failed to search meals');
    final data = jsonDecode(res.body);
    final list = (data['meals'] as List?) ?? [];
    return list.map((e) => MealSummary.fromJson(e)).toList();
  }

  Future<MealDetail> lookupMeal(String id) async {
    final res = await http.get(Uri.parse('$_base/lookup.php?i=$id'));
    if (res.statusCode != 200) throw Exception('Failed to load meal');
    final data = jsonDecode(res.body);
    final list = (data['meals'] as List?) ?? [];
    if (list.isEmpty) throw Exception('Meal not found');
    return MealDetail.fromJson(list.first);
  }

  Future<MealDetail> randomMeal() async {
    final res = await http.get(Uri.parse('$_base/random.php'));
    if (res.statusCode != 200) throw Exception('Failed to load random meal');
    final data = jsonDecode(res.body);
    final list = (data['meals'] as List?) ?? [];
    if (list.isEmpty) throw Exception('Random meal not found');
    return MealDetail.fromJson(list.first);
  }
}
