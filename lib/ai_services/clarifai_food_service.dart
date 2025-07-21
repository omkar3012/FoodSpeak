import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

/// Simplified food detection service focused on Clarifai + free APIs
class ClarifaiFoodService {
  static const String _clarifaiEndpoint = 'https://api.clarifai.com/v2/models/food-item-recognition/outputs';
  static const String _usdaEndpoint = 'https://api.nal.usda.gov/fdc/v1/foods/search';
  static const String _mealDbEndpoint = 'https://www.themealdb.com/api/json/v1/1/search.php';
  
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  final http.Client _httpClient = http.Client();

  /// Get Clarifai API key from secure storage
  Future<String?> getClarifaiApiKey() async {
    String? key = await _secureStorage.read(key: 'clarifai_api_key');
    return key;
  }

  /// Store Clarifai API key securely
  Future<void> storeClarifaiApiKey(String apiKey) async {
    await _secureStorage.write(key: 'clarifai_api_key', value: apiKey);
  }

  /// Check if device is online
  Future<bool> isOnline() async {
    final connectivity = await Connectivity().checkConnectivity();
    return connectivity != ConnectivityResult.none;
  }

  /// Detect food using Clarifai API
  Future<List<FoodPrediction>> detectWithClarifai(File imageFile) async {
    final apiKey = await getClarifaiApiKey();
    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('Clarifai API key not found. Please configure it in settings.');
    }

    try {
      // Convert image to base64
      final bytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(bytes);

      final response = await _httpClient.post(
        Uri.parse(_clarifaiEndpoint),
        headers: {
          'Authorization': 'Key $apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'inputs': [
            {
              'data': {
                'image': {
                  'base64': base64Image,
                }
              }
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final outputs = data['outputs'] ?? [];
        
        if (outputs.isNotEmpty) {
          final concepts = outputs[0]['data']['concepts'] ?? [];
          
          return concepts.map<FoodPrediction>((concept) {
            return FoodPrediction(
              name: concept['name'] ?? 'Unknown',
              confidence: (concept['value'] ?? 0.0).toDouble(),
              category: 'clarifai_food',
              metadata: {
                'id': concept['id'],
                'app_id': concept['app_id'],
              },
            );
          }).toList();
        }
      } else {
        throw Exception('Clarifai API error: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Clarifai detection failed: $e');
    }

    return [];
  }

  /// Get nutrition data from USDA (free, unlimited)
  Future<NutritionalInfo?> getUSDANutrition(String foodName) async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$_usdaEndpoint?query=${Uri.encodeComponent(foodName)}&dataType=Foundation,SR%20Legacy&pageSize=1'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final foods = data['foods'] ?? [];
        
        if (foods.isNotEmpty) {
          final food = foods[0];
          final nutrients = food['foodNutrients'] ?? [];
          
          double calories = 0, protein = 0, carbs = 0, fat = 0, fiber = 0;
          
          for (var nutrient in nutrients) {
            final name = nutrient['nutrientName']?.toString().toLowerCase() ?? '';
            final value = (nutrient['value'] ?? 0).toDouble();
            
            if (name.contains('energy') || name.contains('calorie')) {
              calories = value;
            } else if (name.contains('protein')) {
              protein = value;
            } else if (name.contains('carbohydrate')) {
              carbs = value;
            } else if (name.contains('total lipid') || name.contains('fat')) {
              fat = value;
            } else if (name.contains('fiber')) {
              fiber = value;
            }
          }
          
          return NutritionalInfo(
            calories: calories,
            protein: protein,
            carbs: carbs,
            fat: fat,
            fiber: fiber,
            vitamins: {},
            minerals: {},
          );
        }
      }
    } catch (e) {
      print('USDA API error: $e');
    }
    return null;
  }

  /// Get recipe from TheMealDB (free, unlimited)
  Future<RecipeInfo?> getTheMealDBRecipe(String foodName) async {
    try {
      final response = await _httpClient.get(
        Uri.parse('$_mealDbEndpoint?s=${Uri.encodeComponent(foodName)}'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final meals = data['meals'] ?? [];
        
        if (meals.isNotEmpty) {
          final meal = meals[0];
          
          // Extract ingredients
          final ingredients = <String>[];
          for (int i = 1; i <= 20; i++) {
            final ingredient = meal['strIngredient$i']?.toString();
            final measure = meal['strMeasure$i']?.toString();
            if (ingredient != null && ingredient.isNotEmpty) {
              ingredients.add(measure != null && measure.isNotEmpty 
                ? '$measure $ingredient' 
                : ingredient);
            }
          }
          
          // Parse instructions
          final instructions = meal['strInstructions']?.toString()
            .split(RegExp(r'\.\s+'))
            .where((step) => step.trim().isNotEmpty)
            .map((step) => step.trim())
            .toList() ?? [];
          
          return RecipeInfo(
            title: meal['strMeal'] ?? 'Recipe with $foodName',
            ingredients: ingredients,
            instructions: instructions,
            cookingTime: _estimateCookingTime(instructions),
            difficulty: _estimateDifficulty(ingredients, instructions),
            servings: 4,
            imageUrl: meal['strMealThumb'] ?? '',
          );
        }
      }
    } catch (e) {
      print('TheMealDB API error: $e');
    }
    return null;
  }

  /// Main detection method with fallback to local model
  Future<FoodDetectionResult> detectFood(
    File imageFile, {
    required Future<List<FoodPrediction>> Function(File) localDetection,
  }) async {
    final online = await isOnline();
    List<FoodPrediction> predictions = [];
    String source = 'local';
    
    if (online) {
      try {
        // Try Clarifai first
        predictions = await detectWithClarifai(imageFile);
        source = 'clarifai';
      } catch (e) {
        print('Clarifai failed, falling back to local: $e');
        // Fall back to local detection
        predictions = await localDetection(imageFile);
        source = 'local_fallback';
      }
    } else {
      // Offline - use local detection
      predictions = await localDetection(imageFile);
      source = 'local_offline';
    }

    if (predictions.isEmpty) {
      return FoodDetectionResult(
        foodName: 'Unknown',
        confidence: 0.0,
        predictions: [],
        source: source,
        nutrition: null,
        recipe: null,
        isReliable: false,
      );
    }

    // Get the best prediction
    final bestPrediction = predictions.first;
    final foodName = bestPrediction.name;
    
    // Get nutrition and recipe data (only if online)
    NutritionalInfo? nutrition;
    RecipeInfo? recipe;
    
    if (online) {
      nutrition = await getUSDANutrition(foodName);
      recipe = await getTheMealDBRecipe(foodName);
    }

    return FoodDetectionResult(
      foodName: foodName,
      confidence: bestPrediction.confidence,
      predictions: predictions,
      source: source,
      nutrition: nutrition,
      recipe: recipe,
      isReliable: bestPrediction.confidence > 0.7,
    );
  }

  /// Utility methods
  int _estimateCookingTime(List<String> instructions) {
    if (instructions.length <= 3) return 15;
    if (instructions.length <= 6) return 30;
    if (instructions.length <= 10) return 45;
    return 60;
  }

  String _estimateDifficulty(List<String> ingredients, List<String> instructions) {
    if (ingredients.length <= 5 && instructions.length <= 4) return 'Easy';
    if (ingredients.length <= 10 && instructions.length <= 8) return 'Medium';
    return 'Hard';
  }

  void dispose() {
    _httpClient.close();
  }
}

/// Data classes
class FoodPrediction {
  final String name;
  final double confidence;
  final String category;
  final Map<String, dynamic> metadata;

  FoodPrediction({
    required this.name,
    required this.confidence,
    required this.category,
    this.metadata = const {},
  });
}

class NutritionalInfo {
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final double fiber;
  final Map<String, dynamic> vitamins;
  final Map<String, dynamic> minerals;

  NutritionalInfo({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.fiber,
    this.vitamins = const {},
    this.minerals = const {},
  });
}

class RecipeInfo {
  final String title;
  final List<String> ingredients;
  final List<String> instructions;
  final int cookingTime;
  final String difficulty;
  final int servings;
  final String imageUrl;

  RecipeInfo({
    required this.title,
    required this.ingredients,
    required this.instructions,
    required this.cookingTime,
    required this.difficulty,
    required this.servings,
    this.imageUrl = '',
  });
}

class FoodDetectionResult {
  final String foodName;
  final double confidence;
  final List<FoodPrediction> predictions;
  final String source;
  final NutritionalInfo? nutrition;
  final RecipeInfo? recipe;
  final bool isReliable;

  FoodDetectionResult({
    required this.foodName,
    required this.confidence,
    required this.predictions,
    required this.source,
    this.nutrition,
    this.recipe,
    required this.isReliable,
  });
} 