import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'dart:io';
import 'dart:math';
import 'package:image/image.dart' as img;

Future<bool> showConfirmationDialog(BuildContext context) async {
  return await showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text('Confirmation'),
            content: Text('Are you sure you want to perform this action?'),
            actions: <Widget>[
              TextButton(
                child: Text('Cancel'),
                onPressed: () => Navigator.of(context).pop(false),
              ),
              TextButton(
                child: Text('Confirm'),
                onPressed: () => Navigator.of(context).pop(true),
              ),
            ],
          );
        },
      ) ??
      false;
}

class SignToSign extends StatefulWidget {
  const SignToSign({Key? key}) : super(key: key);

  @override
  State<SignToSign> createState() => _SignToSignState();
}

class FoodDetectionResult {
  final String foodName;
  final double confidence;
  final List<Map<String, dynamic>> topPredictions;
  final bool isReliable;

  FoodDetectionResult({
    required this.foodName,
    required this.confidence,
    required this.topPredictions,
    required this.isReliable,
  });
}

class _SignToSignState extends State<SignToSign> {
  static const double MIN_CONFIDENCE_THRESHOLD = 0.3;
  static const int TOP_PREDICTIONS_COUNT = 3;
  
  late Interpreter _interpreter;
  String finalResult = '';
  String sentence = "";
  File? imageFile;
  final FlutterTts _flutterTts = FlutterTts();
  bool _loading = false;
  String suggestedRecipe = "";
  String detailedResult = "";
  double confidence = 0.0;
  List<Map<String, dynamic>> topPredictions = [];
  
  // Comprehensive food database with all 36 categories
  final Map<String, Map<String, dynamic>> recipes = {
    "Apple": {
      "name": "Apple Cinnamon Salad",
      "nutrition": "Rich in fiber, vitamin C, and antioxidants. Low in calories (95 cal per medium apple).",
      "recipe": "Dice fresh apples and toss with mixed greens and walnuts. Sprinkle with cinnamon and drizzle with honey mustard dressing. Serve as a refreshing, healthy salad.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy"
    },
    "Banana": {
      "name": "Tropical Banana Smoothie",
      "nutrition": "High in potassium, vitamin B6, and natural sugars. Great for energy (105 cal per medium banana).",
      "recipe": "Blend ripe bananas with Greek yogurt, honey, and coconut milk. Add ice cubes and blend until smooth. Perfect for breakfast or post-workout.",
      "cookingTime": "5 minutes",
      "difficulty": "Easy"
    },
    "Beetroot": {
      "name": "Roasted Beetroot & Goat Cheese Salad",
      "nutrition": "Rich in folate, nitrates, and betalains. Good for heart health (58 cal per cup).",
      "recipe": "Roast beetroot at 400°F for 45 minutes until tender. Slice and arrange with goat cheese, arugula, and walnuts. Drizzle with balsamic glaze.",
      "cookingTime": "50 minutes",
      "difficulty": "Medium"
    },
    "Bell Pepper": {
      "name": "Mediterranean Stuffed Bell Peppers",
      "nutrition": "High in vitamin C, vitamin A, and antioxidants. Low in calories (30 cal per pepper).",
      "recipe": "Cut bell peppers in half and remove seeds. Stuff with cooked quinoa, black beans, diced tomatoes, and feta cheese. Bake at 375°F for 25 minutes.",
      "cookingTime": "35 minutes",
      "difficulty": "Medium"
    },
    "Cabbage": {
      "name": "Asian Cabbage Stir-Fry",
      "nutrition": "High in vitamin K, vitamin C, and fiber. Very low in calories (22 cal per cup).",
      "recipe": "Heat sesame oil in a wok. Add minced garlic and ginger, then shredded cabbage. Stir-fry for 5 minutes, add soy sauce and chili flakes.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy"
    },
    "Capsicum": {
      "name": "Colorful Capsicum Fajitas",
      "nutrition": "Rich in vitamin C, folate, and carotenoids. Supports immune system (30 cal per pepper).",
      "recipe": "Slice capsicum and onions into strips. Sauté with cumin and paprika until tender. Serve in warm tortillas with lime juice.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy"
    },
    "Carrot": {
      "name": "Honey Glazed Carrots",
      "nutrition": "High in beta-carotene, fiber, and vitamin K. Good for eye health (25 cal per medium carrot).",
      "recipe": "Cut carrots into sticks. Sauté in butter, add honey and thyme. Cook until tender and glazed, about 15 minutes.",
      "cookingTime": "20 minutes",
      "difficulty": "Easy"
    },
    "Cauliflower": {
      "name": "Spiced Cauliflower Rice",
      "nutrition": "Low in carbs, high in vitamin C and fiber. Great rice substitute (25 cal per cup).",
      "recipe": "Pulse cauliflower until rice-like. Sauté onions and garlic, add cauliflower rice and spices. Cook for 8-10 minutes.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy"
    },
    "Chilli Pepper": {
      "name": "Spicy Chili Oil",
      "nutrition": "Contains capsaicin which may boost metabolism and reduce inflammation (18 cal per pepper).",
      "recipe": "Heat oil gently, add sliced garlic and ginger. Add dried chili peppers and cook on low heat for 10 minutes. Strain and store.",
      "cookingTime": "15 minutes",
      "difficulty": "Medium"
    },
    "Corn": {
      "name": "Mexican Street Corn Salad",
      "nutrition": "Good source of fiber, vitamin C, and antioxidants (132 cal per cup).",
      "recipe": "Char corn kernels in a hot pan. Mix with lime juice, crumbled cotija cheese, chili powder, and chopped cilantro.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy"
    },
    "Cucumber": {
      "name": "Greek Cucumber Salad",
      "nutrition": "High water content, low calories. Contains vitamin K and potassium (16 cal per cup).",
      "recipe": "Slice cucumbers and red onion thinly. Toss with crumbled feta, olive oil, lemon juice, and fresh dill. Chill before serving.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy"
    },
    "Eggplant": {
      "name": "Mediterranean Baba Ganoush",
      "nutrition": "Rich in fiber, antioxidants, and potassium. Low in calories (35 cal per cup).",
      "recipe": "Roast whole eggplant until soft. Scoop out flesh and blend with tahini, lemon juice, minced garlic, and olive oil.",
      "cookingTime": "55 minutes",
      "difficulty": "Medium"
    },
    "Garlic": {
      "name": "Roasted Garlic Spread",
      "nutrition": "Contains allicin with antimicrobial properties. Supports heart health (4 cal per clove).",
      "recipe": "Cut tops off garlic bulbs, drizzle with olive oil. Wrap in foil and roast at 400°F for 30 minutes. Squeeze out soft cloves.",
      "cookingTime": "35 minutes",
      "difficulty": "Easy"
    },
    "Ginger": {
      "name": "Fresh Ginger Tea",
      "nutrition": "Anti-inflammatory properties, aids digestion. May reduce nausea (1 cal per tsp).",
      "recipe": "Slice fresh ginger thinly. Simmer in water for 10 minutes. Strain and add honey and lemon juice to taste.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy"
    },
    "Grapes": {
      "name": "Roasted Grape & Brie Crostini",
      "nutrition": "Rich in antioxidants, particularly resveratrol. Good source of vitamin C (62 cal per cup).",
      "recipe": "Roast grapes with rosemary at 400°F for 20 minutes. Toast baguette, spread with brie, top with roasted grapes and honey.",
      "cookingTime": "25 minutes",
      "difficulty": "Easy"
    },
    "Jalepeno": {
      "name": "Jalapeño Poppers",
      "nutrition": "Contains capsaicin and vitamin C. May boost metabolism (4 cal per pepper).",
      "recipe": "Halve jalapeños and remove seeds. Fill with cream cheese mixture. Wrap with bacon and bake at 400°F for 20 minutes.",
      "cookingTime": "30 minutes",
      "difficulty": "Medium"
    },
    "Kiwi": {
      "name": "Kiwi Fruit Salsa",
      "nutrition": "Extremely high in vitamin C, good source of fiber and potassium (61 cal per fruit).",
      "recipe": "Dice kiwi fruit and mix with finely chopped red onion, cilantro, minced jalapeño, lime juice, and salt.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy"
    },
    "Lemon": {
      "name": "Lemon Herb Marinade",
      "nutrition": "High in vitamin C and citric acid. Aids in iron absorption (17 cal per lemon).",
      "recipe": "Combine fresh lemon juice, olive oil, minced garlic, chopped herbs, and salt. Use to marinate proteins for 30+ minutes.",
      "cookingTime": "5 minutes prep",
      "difficulty": "Easy"
    },
    "Lettuce": {
      "name": "Asian Lettuce Wraps",
      "nutrition": "Low in calories, good source of vitamin A and folate (5 cal per cup).",
      "recipe": "Sauté ground chicken with ginger, soy sauce, and diced water chestnuts. Serve in lettuce cups with green onions.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy"
    },
    "Mango": {
      "name": "Tropical Mango Smoothie Bowl",
      "nutrition": "Rich in vitamin A, vitamin C, and fiber. Contains digestive enzymes (107 cal per cup).",
      "recipe": "Blend frozen mango chunks with coconut milk and yogurt until thick. Top with granola, coconut flakes, and berries.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy"
    },
    "Onion": {
      "name": "Caramelized Onion Tart",
      "nutrition": "Contains quercetin and sulfur compounds. May support heart health (46 cal per medium onion).",
      "recipe": "Slowly caramelize sliced onions for 30 minutes. Spread on puff pastry with cheese and egg-cream mixture. Bake at 375°F for 25 minutes.",
      "cookingTime": "60 minutes",
      "difficulty": "Medium"
    },
    "Orange": {
      "name": "Orange Glazed Chicken",
      "nutrition": "High in vitamin C, folate, and flavonoids. Supports immune system (47 cal per orange).",
      "recipe": "Marinate chicken in orange juice, soy sauce, and garlic. Pan-sear chicken, then glaze with reduced orange juice and honey mixture.",
      "cookingTime": "35 minutes",
      "difficulty": "Medium"
    },
    "Paprika": {
      "name": "Paprika Roasted Potatoes",
      "nutrition": "Rich in vitamin A and antioxidants. Adds flavor without calories (6 cal per tsp).",
      "recipe": "Cut potatoes into chunks, toss with olive oil, paprika, garlic powder, and salt. Roast at 425°F for 35 minutes until crispy.",
      "cookingTime": "40 minutes",
      "difficulty": "Easy"
    },
    "Pear": {
      "name": "Poached Pears in Wine",
      "nutrition": "Good source of fiber and vitamin C. Contains antioxidants (101 cal per pear).",
      "recipe": "Peel pears and poach in red wine with spices for 20 minutes. Reduce the poaching liquid to a syrup and serve.",
      "cookingTime": "35 minutes",
      "difficulty": "Medium"
    },
    "Peas": {
      "name": "Mint Pea Puree",
      "nutrition": "High in protein, fiber, and vitamins A, C, and K (134 cal per cup).",
      "recipe": "Blanch fresh peas for 3 minutes, then blend with mint, butter, and cream until smooth. Season with salt and pepper.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy"
    },
    "Pineapple": {
      "name": "Grilled Pineapple with Coconut",
      "nutrition": "Contains bromelain enzyme, high in vitamin C and manganese (82 cal per cup).",
      "recipe": "Slice pineapple into rings, grill for 3 minutes each side. Sprinkle with toasted coconut flakes, drizzle with honey and lime juice.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy"
    },
    "Pomegranate": {
      "name": "Pomegranate Molasses Glaze",
      "nutrition": "Extremely high in antioxidants. Anti-inflammatory properties (134 cal per cup seeds).",
      "recipe": "Reduce pomegranate juice with sugar and lemon juice until syrupy. Use as glaze for grilled lamb or chicken.",
      "cookingTime": "20 minutes",
      "difficulty": "Medium"
    },
    "Potato": {
      "name": "Garlic Herb Roasted Potatoes",
      "nutrition": "Good source of potassium, vitamin C, and complex carbohydrates (161 cal per medium potato).",
      "recipe": "Cut potatoes into wedges, toss with minced garlic, herbs, olive oil, and salt. Roast at 425°F for 30-35 minutes.",
      "cookingTime": "40 minutes",
      "difficulty": "Easy"
    },
    "Raddish": {
      "name": "Pickled Radish Salad",
      "nutrition": "Low in calories, good source of vitamin C and fiber (12 cal per cup).",
      "recipe": "Thinly slice radishes, salt for 15 minutes, then rinse. Toss with rice vinegar, sugar, sesame oil, and chopped scallions.",
      "cookingTime": "20 minutes + chilling",
      "difficulty": "Easy"
    },
    "Soy beans": {
      "name": "Edamame Hummus",
      "nutrition": "Complete protein, high in fiber, folate, and isoflavones (189 cal per cup).",
      "recipe": "Steam edamame for 5 minutes, then blend with tahini, lemon juice, garlic, olive oil, and salt until smooth.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy"
    },
    "Spinach": {
      "name": "Creamed Spinach",
      "nutrition": "Extremely high in iron, vitamin K, and folate. Rich in antioxidants (7 cal per cup raw).",
      "recipe": "Sauté garlic in butter, add spinach until wilted. Add cream and nutmeg, simmer until thickened. Stir in Parmesan cheese.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy"
    },
    "Sweetcorn": {
      "name": "Corn Chowder",
      "nutrition": "Good source of fiber, thiamine, and folate. Provides sustained energy (132 cal per cup).",
      "recipe": "Sauté onions, add diced potatoes and corn kernels. Add broth, simmer until tender. Stir in cream and herbs.",
      "cookingTime": "30 minutes",
      "difficulty": "Medium"
    },
    "Sweet potato": {
      "name": "Cinnamon Roasted Sweet Potatoes",
      "nutrition": "High in beta-carotene, fiber, and potassium. Lower glycemic index than regular potatoes (112 cal per medium).",
      "recipe": "Cube sweet potatoes, toss with olive oil, cinnamon, maple syrup, and salt. Roast at 400°F for 25 minutes. Top with pecans.",
      "cookingTime": "30 minutes",
      "difficulty": "Easy"
    },
    "Tomato": {
      "name": "Caprese Salad",
      "nutrition": "Rich in lycopene, vitamin C, and potassium. Lycopene better absorbed when cooked (32 cal per medium).",
      "recipe": "Slice tomatoes and mozzarella. Arrange alternating with basil leaves. Drizzle with olive oil and balsamic glaze.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy"
    },
    "Turnip": {
      "name": "Honey Glazed Turnips",
      "nutrition": "Good source of vitamin C, fiber, and potassium. Lower in calories than potatoes (36 cal per cup).",
      "recipe": "Peel and quarter turnips. Sauté in butter until tender, about 15 minutes. Add honey and thyme, cook until glazed.",
      "cookingTime": "20 minutes",
      "difficulty": "Easy"
    },
    "Watermelon": {
      "name": "Watermelon Feta Salad",
      "nutrition": "High water content, contains lycopene and vitamin C. Very low in calories (46 cal per cup).",
      "recipe": "Cube watermelon and arrange with crumbled feta and torn mint leaves. Drizzle with lime juice and olive oil, finish with black pepper.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy"
    }
  };

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  @override
  void dispose() {
    _interpreter.close();
    _flutterTts.stop();
    super.dispose();
  }

  Future<void> _loadModel() async {
    try {
      _interpreter =
          await Interpreter.fromAsset('assets/food_classifier_model.tflite');
      print('Model loaded successfully');
    } catch (e) {
      print('Failed to load model: $e');
    }
  }

  Future<void> _imageSelection(ImageSource source) async {
    final pickedFile = await ImagePicker().pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        imageFile = File(pickedFile.path);
        _loading = true;
      });
      await _imageClassification(imageFile!);
    }
  }

  Future<void> _imageClassification(File image) async {
    try {
      // Enhanced image preprocessing
      img.Image? imageInput = img.decodeImage(image.readAsBytesSync());
      if (imageInput == null) {
        setState(() {
          sentence = "Failed to process image. Please try again.";
          _loading = false;
        });
        return;
      }

      // Enhance image quality
      imageInput = img.adjustColor(imageInput, brightness: 1.1, contrast: 1.1);
      
      // Resize with better interpolation
      imageInput = img.copyResize(
        imageInput, 
        width: 128, 
        height: 128,
        interpolation: img.Interpolation.cubic
      );

      // Improved normalization
      final inputData = <double>[];
      for (int y = 0; y < imageInput.height; y++) {
        for (int x = 0; x < imageInput.width; x++) {
          final pixel = imageInput.getPixel(x, y);
          // Extract RGB values and normalize to [-1, 1]
          final r = (pixel.r / 127.5) - 1.0;
          final g = (pixel.g / 127.5) - 1.0;
          final b = (pixel.b / 127.5) - 1.0;
          inputData.addAll([r, g, b]);
        }
      }

      // Run inference
      final input = [inputData];
      final output = List.filled(1, List.filled(36, 0.0));
      _interpreter.run(input, output);

      // Apply softmax for better probability distribution
      final logits = output[0].cast<double>();
      final maxVal = logits.reduce(max);
      final expValues = logits.map((x) => exp(x - maxVal)).toList();
      final sumExp = expValues.reduce((a, b) => a + b);
      final probabilities = expValues.map((x) => x / sumExp).toList();

      // Get top predictions
      final labels = await _loadLabels();
      final predictions = <Map<String, dynamic>>[];
      
      for (int i = 0; i < probabilities.length && i < labels.length; i++) {
        predictions.add({
          'label': labels[i].trim(),
          'confidence': probabilities[i],
          'index': i,
        });
      }

      // Sort by confidence
      predictions.sort((a, b) => b['confidence'].compareTo(a['confidence']));
      
      // Get top N predictions
      final topPreds = predictions.take(TOP_PREDICTIONS_COUNT).toList();
      final topConfidence = topPreds.first['confidence'];
      final topFood = topPreds.first['label'];
      
      setState(() {
        finalResult = topFood;
        confidence = topConfidence;
        topPredictions = topPreds;
        
        // Generate detailed result
        if (topConfidence >= MIN_CONFIDENCE_THRESHOLD) {
          final foodInfo = recipes[topFood];
          if (foodInfo != null) {
            suggestedRecipe = foodInfo['recipe'];
            detailedResult = _generateDetailedResult(topFood, topConfidence, topPreds, foodInfo);
            sentence = "Detected: $topFood (${(topConfidence * 100).toStringAsFixed(1)}% confidence)";
          } else {
            suggestedRecipe = "Recipe information not available for $topFood.";
            detailedResult = "Detected: $topFood, but no recipe information is available.";
            sentence = "Detected: $topFood (${(topConfidence * 100).toStringAsFixed(1)}% confidence)";
          }
        } else {
          suggestedRecipe = "Low confidence detection. Please try with a clearer image.";
          detailedResult = "Unable to reliably identify the food item. Please try with better lighting or a clearer image.";
          sentence = "Low confidence detection. Best guess: $topFood (${(topConfidence * 100).toStringAsFixed(1)}%)";
        }
        
        _loading = false;
      });

    } catch (e) {
      print('Image classification error: $e');
      setState(() {
        sentence = "Error during image classification: ${e.toString()}";
        suggestedRecipe = "Classification failed. Please try again.";
        detailedResult = "An error occurred during food detection.";
        _loading = false;
      });
    }
  }

  String _generateDetailedResult(String foodName, double conf, List<Map<String, dynamic>> predictions, Map<String, dynamic> foodInfo) {
    final buffer = StringBuffer();
    buffer.writeln("🍽️ ${foodInfo['name']}");
    buffer.writeln("📊 Confidence: ${(conf * 100).toStringAsFixed(1)}%");
    buffer.writeln("⏱️ Cooking Time: ${foodInfo['cookingTime']}");
    buffer.writeln("🎯 Difficulty: ${foodInfo['difficulty']}");
    buffer.writeln("\n💡 Nutrition: ${foodInfo['nutrition']}");
    buffer.writeln("\n📝 Recipe: ${foodInfo['recipe']}");
    
    if (predictions.length > 1) {
      buffer.writeln("\n🤔 Alternative possibilities:");
      for (int i = 1; i < predictions.length; i++) {
        final pred = predictions[i];
        buffer.writeln("• ${pred['label']}: ${(pred['confidence'] * 100).toStringAsFixed(1)}%");
      }
    }
    
    return buffer.toString();
  }

  Future<List<String>> _loadLabels() async {
    return await DefaultAssetBundle.of(context)
        .loadString('assets/labels.txt')
        .then((value) => value.split('\n'));
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Item to Recipe",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.teal,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.west, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(screenWidth * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // Image selection buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: Icon(Icons.camera_alt, color: Colors.white),
                        label: Text(
                          "Camera",
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                        onPressed: () async {
                          bool confirmed = await showConfirmationDialog(context);
                          if (confirmed) {
                            await _imageSelection(ImageSource.camera);
                            if (suggestedRecipe.isNotEmpty) {
                              _readAloud(detailedResult.isNotEmpty ? detailedResult : suggestedRecipe);
                            }
                          }
                        },
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.03),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: Icon(Icons.photo_library, color: Colors.white),
                        label: Text(
                          "Gallery",
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                        onPressed: () async {
                          bool confirmed = await showConfirmationDialog(context);
                          if (confirmed) {
                            await _imageSelection(ImageSource.gallery);
                            if (suggestedRecipe.isNotEmpty) {
                              _readAloud(detailedResult.isNotEmpty ? detailedResult : suggestedRecipe);
                            }
                          }
                        },
                      ),
                    ),
                  ],
                ),
                
                SizedBox(height: screenHeight * 0.03),
                
                // Display selected image
                if (imageFile != null)
                  Card(
                    elevation: 4,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        imageFile!,
                        height: screenHeight * 0.25,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                
                SizedBox(height: screenHeight * 0.03),
                
                // Loading indicator
                if (_loading)
                  Card(
                    color: Colors.teal.shade50,
                    child: Padding(
                      padding: EdgeInsets.all(screenWidth * 0.05),
                      child: Column(
                        children: [
                          CircularProgressIndicator(color: Colors.teal),
                          SizedBox(height: 16),
                          Text(
                            "Analyzing your food image...",
                            style: TextStyle(
                              color: Colors.teal.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                
                // Results section
                if (!_loading && finalResult.isNotEmpty) ...[
                  // Main detection result
                  Card(
                    color: confidence >= MIN_CONFIDENCE_THRESHOLD ? Colors.teal : Colors.orange,
                    child: Padding(
                      padding: EdgeInsets.all(screenWidth * 0.05),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                confidence >= MIN_CONFIDENCE_THRESHOLD 
                                  ? Icons.check_circle 
                                  : Icons.warning,
                                color: Colors.white,
                                size: 24,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  sentence,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (topPredictions.length > 1) ...[
                            SizedBox(height: 10),
                            Text(
                              "Alternative predictions:",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            ...topPredictions.skip(1).take(2).map((pred) => 
                              Padding(
                                padding: EdgeInsets.only(left: 20, top: 4),
                                child: Text(
                                  "• ${pred['label']}: ${(pred['confidence'] * 100).toStringAsFixed(1)}%",
                                  style: TextStyle(color: Colors.white70),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  
                  SizedBox(height: screenHeight * 0.02),
                  
                  // Detailed recipe information
                  if (detailedResult.isNotEmpty && confidence >= MIN_CONFIDENCE_THRESHOLD)
                    Card(
                      color: Colors.white,
                      elevation: 4,
                      child: Padding(
                        padding: EdgeInsets.all(screenWidth * 0.05),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Recipe & Nutrition Info",
                              style: TextStyle(
                                color: Colors.teal.shade700,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              detailedResult,
                              style: TextStyle(
                                color: Colors.grey.shade700,
                                fontSize: 14,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
                
                SizedBox(height: screenHeight * 0.1),
              ],
            ),
          ),
        ),
        floatingActionButton: finalResult.isNotEmpty 
          ? FloatingActionButton.extended(
              backgroundColor: Colors.blue,
              onPressed: () {
                _readAloud(detailedResult.isNotEmpty ? detailedResult : suggestedRecipe);
              },
              icon: Icon(Icons.volume_up, color: Colors.white),
              label: Text("Read Recipe", style: TextStyle(color: Colors.white)),
              tooltip: "Read the detected food and recipe aloud",
            )
          : FloatingActionButton(
              backgroundColor: Colors.blue,
              onPressed: () {
                _readAloud("Welcome to FoodSpeak! Take a photo of food to get recipe suggestions with detailed nutritional information. The app can detect 36 different types of food items.");
              },
              child: Icon(Icons.info, color: Colors.white),
              tooltip: "App Information",
            ),
      ),
    );
  }

  void _readAloud(String text) async {
    try {
      await _flutterTts.setLanguage("en-US");
      await _flutterTts.setPitch(1.0);
      await _flutterTts.setSpeechRate(0.5);
      
      if (finalResult.isNotEmpty && confidence > 0) {
        String ttsText = "";
        
        if (confidence >= MIN_CONFIDENCE_THRESHOLD) {
          final foodInfo = recipes[finalResult];
          if (foodInfo != null) {
            ttsText = "I detected ${finalResult} with ${(confidence * 100).toStringAsFixed(0)} percent confidence. ";
            ttsText += "Here's the recipe for ${foodInfo['name']}: ";
            ttsText += foodInfo['recipe'];
            ttsText += " This recipe takes ${foodInfo['cookingTime']} and is ${foodInfo['difficulty']} to make. ";
            ttsText += "Nutritional benefits: ${foodInfo['nutrition']}";
          } else {
            ttsText = "I detected ${finalResult} with ${(confidence * 100).toStringAsFixed(0)} percent confidence, but I don't have recipe information for this food item.";
          }
        } else {
          ttsText = "I'm not very confident about this detection. My best guess is ${finalResult} with only ${(confidence * 100).toStringAsFixed(0)} percent confidence. ";
          ttsText += "Please try taking a clearer picture with better lighting for more accurate results.";
          
          if (topPredictions.length > 1) {
            ttsText += " Other possibilities include ";
            for (int i = 1; i < min(3, topPredictions.length); i++) {
              if (i > 1) ttsText += ", ";
              ttsText += topPredictions[i]['label'];
            }
            ttsText += ".";
          }
        }
        
        await _flutterTts.speak(ttsText);
      } else if (text.isNotEmpty) {
        await _flutterTts.speak(text);
      } else {
        await _flutterTts.speak("No food item detected. Please try again with a clear image of food.");
      }
    } catch (e) {
      print('TTS error: $e');
      // Fallback to simple text if there's an error
      await _flutterTts.speak(text.isNotEmpty ? text : "Unable to provide audio feedback.");
    }
  }
}
