import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/recipe_model.dart';

class StorageService {
  static const String _storageKey = 'favorite_recipes_data';

  Future<List<Recipe>> getSavedRecipes() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> rawList = prefs.getStringList(_storageKey) ?? [];

    return rawList
        .map((item) => Recipe.fromStorageJson(jsonDecode(item)))
        .toList();
  }

  Future<Recipe?> getSavedRecipeById(String id) async {
    final list = await getSavedRecipes();
    try {
      return list.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveOrUpdateRecipe(Recipe recipe) async {
    final prefs = await SharedPreferences.getInstance();
    final List<Recipe> currentList = await getSavedRecipes();

    final index = currentList.indexWhere((item) => item.id == recipe.id);
    if (index >= 0) {
      currentList[index] = recipe;
    } else {
      currentList.insert(0, recipe);
    }

    final List<String> encodedList =
        currentList.map((item) => jsonEncode(item.toJson())).toList();
    await prefs.setStringList(_storageKey, encodedList);
  }

  Future<void> removeRecipe(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final List<Recipe> currentList = await getSavedRecipes();

    currentList.removeWhere((item) => item.id == id);

    final List<String> encodedList =
        currentList.map((item) => jsonEncode(item.toJson())).toList();
    await prefs.setStringList(_storageKey, encodedList);
  }
}