import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

/// Clarifai Workflow Service - Uses workflow API for cost-effective food detection
class ClarifaiWorkflowService {
  static const String _workflowEndpoint = 'https://api.clarifai.com/v2/workflows';
  static const String _usdaEndpoint = 'https://api.nal.usda.gov/fdc/v1/foods/search';
  static const String _mealDbEndpoint = 'https://www.themealdb.com/api/json/v1/1/search.php';
  
  // Default workflow configuration
  static const String _defaultUserId = 'omkar3012';
  static const String _defaultAppId = 'FoodSpeak';
  static const String _defaultWorkflowId = 'General';
  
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

  /// Detect food using Clarifai Workflow API
  Future<List<FoodPrediction>> detectWithWorkflow(File imageFile) async {
    final apiKey = await getClarifaiApiKey();
    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('Clarifai API key not found. Please configure it in settings.');
    }

    try {
      // Convert image to base64
      final bytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(bytes);

      // Build workflow request
      final requestBody = {
        'inputs': [
          {
            'data': {
              'image': {
                'base64': base64Image,
              }
            }
          }
        ]
      };

      final response = await _httpClient.post(
        Uri.parse('$_workflowEndpoint/$_defaultWorkflowId/results'),
        headers: {
          'Authorization': 'Key $apiKey',
          'Content-Type': 'application/json',
          'X-Clarifai-User-Id': _defaultUserId,
          'X-Clarifai-App-Id': _defaultAppId,
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final results = data['results'] ?? [];
        
        if (results.isNotEmpty) {
          final outputs = results[0]['outputs'] ?? [];
          final predictions = <FoodPrediction>[];
          
          // Process each model output in the workflow
          for (var output in outputs) {
            final model = output['model'] ?? {};
            final modelId = model['id'] ?? 'unknown';
            final concepts = output['data']?['concepts'] ?? [];
            
            // Filter for food-related concepts
            for (var concept in concepts) {
              final name = concept['name'] ?? 'Unknown';
              final confidence = (concept['value'] ?? 0.0).toDouble();
              
              // Only include predictions with reasonable confidence
              if (confidence > 0.1) {
                predictions.add(FoodPrediction(
                  name: name,
                  confidence: confidence,
                  category: 'workflow_$modelId',
                  metadata: {
                    'model_id': modelId,
                    'id': concept['id'],
                    'app_id': concept['app_id'],
                  },
                ));
              }
            }
          }
          
          // Sort by confidence and remove duplicates
          predictions.sort((a, b) => b.confidence.compareTo(a.confidence));
          
          // Remove duplicates based on name (case-insensitive)
          final uniquePredictions = <FoodPrediction>[];
          final seenNames = <String>{};
          
          for (var prediction in predictions) {
            final normalizedName = prediction.name.toLowerCase().trim();
            if (!seenNames.contains(normalizedName)) {
              seenNames.add(normalizedName);
              uniquePredictions.add(prediction);
            }
          }
          
          return uniquePredictions;
        }
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please check your Clarifai API key.');
      } else if (response.statusCode == 404) {
        throw Exception('Workflow not found. Please check your workflow configuration.');
      } else {
        throw Exception('Clarifai Workflow API error: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') || e.toString().contains('TimeoutException')) {
        throw Exception('Network error. Please check your internet connection.');
      }
      throw Exception('Clarifai workflow detection failed: $e');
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

  /// Main detection method with workflow API
  Future<FoodDetectionResult> detectFood(
    File imageFile, {
    required Future<List<FoodPrediction>> Function(File) localDetection,
  }) async {
    final online = await isOnline();
    List<FoodPrediction> predictions = [];
    String source = 'local';
    
    if (online) {
      try {
        // Try Clarifai Workflow first
        predictions = await detectWithWorkflow(imageFile);
        source = 'clarifai_workflow';
      } catch (e) {
        print('Clarifai Workflow failed, falling back to local: $e');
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

  /// Get available workflows for the user
  Future<List<WorkflowInfo>> getAvailableWorkflows() async {
    final apiKey = await getClarifaiApiKey();
    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('Clarifai API key not found.');
    }

    try {
      final response = await _httpClient.get(
        Uri.parse('$_workflowEndpoint'),
        headers: {
          'Authorization': 'Key $apiKey',
          'Content-Type': 'application/json',
          'X-Clarifai-User-Id': _defaultUserId,
          'X-Clarifai-App-Id': _defaultAppId,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final workflows = data['workflows'] ?? [];
        
        return workflows.map<WorkflowInfo>((workflow) {
          return WorkflowInfo(
            id: workflow['id'] ?? '',
            name: workflow['display_name'] ?? workflow['id'] ?? '',
            description: workflow['description'] ?? '',
            models: (workflow['workflow']?['nodes'] ?? []).map<String>((node) {
              return node['model']?['id'] ?? '';
            }).toList(),
          );
        }).toList();
      } else {
        throw Exception('Failed to fetch workflows: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching workflows: $e');
    }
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

class WorkflowInfo {
  final String id;
  final String name;
  final String description;
  final List<String> models;

  WorkflowInfo({
    required this.id,
    required this.name,
    required this.description,
    required this.models,
  });
} 