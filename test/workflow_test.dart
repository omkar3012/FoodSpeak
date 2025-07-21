import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodspeak_final/main.dart';
import 'package:foodspeak_final/signtotext.dart';
import 'package:foodspeak_final/texttosign.dart';
import 'package:foodspeak_final/signtosign.dart';
import 'package:foodspeak_final/clarifai_enhanced_page.dart';
import 'package:foodspeak_final/ai_services/api_key_manager.dart';
import 'package:foodspeak_final/ai_services/clarifai_workflow_service.dart' as workflow;

void main() {
  group('FoodSpeak App Workflow Tests', () {
    testWidgets('Main app should load with all three functionalities', (WidgetTester tester) async {
      // Build the main app
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Verify the main page loads
      expect(find.text('FoodSpeak'), findsOneWidget);
      
      // Verify all three main functionalities are present
      expect(find.text('Food Item Detection'), findsOneWidget);
      expect(find.text('Recipe Lookup'), findsOneWidget);
      expect(find.text('Cookbook'), findsOneWidget);
      expect(find.text('Enhanced AI Detection'), findsOneWidget);
    });

    testWidgets('Food Item Detection should be accessible', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Tap on Food Item Detection
      await tester.tap(find.text('Food Item Detection'));
      await tester.pumpAndSettle();

      // Verify we're in the ImageDetectApp
      expect(find.byType(ImageDetectApp), findsOneWidget);
    });

    testWidgets('Recipe Lookup should be accessible', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Tap on Recipe Lookup
      await tester.tap(find.text('Recipe Lookup'));
      await tester.pumpAndSettle();

      // Verify we're in the MyCustomForm
      expect(find.byType(MyCustomForm), findsOneWidget);
    });

    testWidgets('Cookbook should be accessible', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Tap on Cookbook
      await tester.tap(find.text('Cookbook'));
      await tester.pumpAndSettle();

      // Verify we're in the SignToSign
      expect(find.byType(SignToSign), findsOneWidget);
    });

    testWidgets('Enhanced AI Detection should be accessible', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Tap on Enhanced AI Detection
      await tester.tap(find.text('Enhanced AI Detection'));
      await tester.pumpAndSettle();

      // Verify we're in the ClarifaiEnhancedPage
      expect(find.byType(ClarifaiEnhancedPage), findsOneWidget);
    });

    testWidgets('API Key Manager should be accessible', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      // Tap on settings icon
      await tester.tap(find.byIcon(Icons.settings));
      await tester.pumpAndSettle();

      // Verify we're in the ApiKeyManager
      expect(find.byType(ApiKeyManager), findsOneWidget);
    });

    testWidgets('Environment variables should be loaded', (WidgetTester tester) async {
      // This test verifies that the environment variables are properly loaded
      // The main() function should load dotenv without errors
      expect(() => main(), returnsNormally);
    });
  });

  group('ClarifaiWorkflowService Tests', () {
    late workflow.ClarifaiWorkflowService service;

    setUp(() {
      service = workflow.ClarifaiWorkflowService();
    });

    tearDown(() {
      service.dispose();
    });

    test('should create service instance', () {
      expect(service, isNotNull);
    });

    test('should handle empty API key', () async {
      // Clear any existing API key
      await service.storeClarifaiApiKey('');
      
      final apiKey = await service.getClarifaiApiKey();
      expect(apiKey, isNull);
    });

    test('should store and retrieve API key', () async {
      const testKey = 'test_api_key_123456789';
      await service.storeClarifaiApiKey(testKey);
      
      final retrievedKey = await service.getClarifaiApiKey();
      expect(retrievedKey, equals(testKey));
    });

    test('should create FoodPrediction with correct properties', () {
      final prediction = workflow.FoodPrediction(
        name: 'Apple',
        confidence: 0.95,
        category: 'workflow_food',
        metadata: {'model_id': 'food-model'},
      );

      expect(prediction.name, equals('Apple'));
      expect(prediction.confidence, equals(0.95));
      expect(prediction.category, equals('workflow_food'));
      expect(prediction.metadata['model_id'], equals('food-model'));
    });

    test('should create NutritionalInfo with correct properties', () {
      final nutrition = workflow.NutritionalInfo(
        calories: 100.0,
        protein: 5.0,
        carbs: 20.0,
        fat: 2.0,
        fiber: 3.0,
      );

      expect(nutrition.calories, equals(100.0));
      expect(nutrition.protein, equals(5.0));
      expect(nutrition.carbs, equals(20.0));
      expect(nutrition.fat, equals(2.0));
      expect(nutrition.fiber, equals(3.0));
    });

    test('should create RecipeInfo with correct properties', () {
      final recipe = workflow.RecipeInfo(
        title: 'Apple Pie',
        ingredients: ['Apples', 'Flour', 'Sugar'],
        instructions: ['Mix ingredients', 'Bake'],
        cookingTime: 45,
        difficulty: 'Medium',
        servings: 8,
      );

      expect(recipe.title, equals('Apple Pie'));
      expect(recipe.ingredients, hasLength(3));
      expect(recipe.instructions, hasLength(2));
      expect(recipe.cookingTime, equals(45));
      expect(recipe.difficulty, equals('Medium'));
      expect(recipe.servings, equals(8));
    });

    test('should create FoodDetectionResult with correct properties', () {
      final predictions = [
        workflow.FoodPrediction(name: 'Apple', confidence: 0.95, category: 'workflow'),
      ];

      final result = workflow.FoodDetectionResult(
        foodName: 'Apple',
        confidence: 0.95,
        predictions: predictions,
        source: 'clarifai_workflow',
        isReliable: true,
      );

      expect(result.foodName, equals('Apple'));
      expect(result.confidence, equals(0.95));
      expect(result.predictions, hasLength(1));
      expect(result.source, equals('clarifai_workflow'));
      expect(result.isReliable, isTrue);
    });

    test('should create WorkflowInfo with correct properties', () {
      final workflowInfo = workflow.WorkflowInfo(
        id: 'general',
        name: 'General Workflow',
        description: 'A general purpose workflow',
        models: ['model1', 'model2'],
      );

      expect(workflowInfo.id, equals('general'));
      expect(workflowInfo.name, equals('General Workflow'));
      expect(workflowInfo.description, equals('A general purpose workflow'));
      expect(workflowInfo.models, hasLength(2));
    });
  });
} 