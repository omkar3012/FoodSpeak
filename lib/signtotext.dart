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

class ImageDetectApp extends StatefulWidget {
  const ImageDetectApp({Key? key}) : super(key: key);

  @override
  State<ImageDetectApp> createState() => _ImageDetectAppState();
}

class _ImageDetectAppState extends State<ImageDetectApp> {
  static const double MIN_CONFIDENCE_THRESHOLD = 0.3;
  static const int TOP_PREDICTIONS_COUNT = 3;
  
  late Interpreter _interpreter;
  String finalResult = '';
  String sentence = "";
  File? imageFile;
  final FlutterTts _flutterTts = FlutterTts();
  bool _loading = false;
  double confidence = 0.0;
  List<Map<String, dynamic>> topPredictions = [];
  String detailedResult = "";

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
        
        // Generate result text
        if (topConfidence >= MIN_CONFIDENCE_THRESHOLD) {
          sentence = "Detected: $topFood (${(topConfidence * 100).toStringAsFixed(1)}% confidence)";
          detailedResult = _generateDetailedResult(topFood, topConfidence, topPreds);
        } else {
          sentence = "Low confidence: $topFood (${(topConfidence * 100).toStringAsFixed(1)}%)";
          detailedResult = "Unable to reliably identify the food item. Please try with better lighting or a clearer image.";
        }
        
        _loading = false;
      });

    } catch (e) {
      print('Image classification error: $e');
      setState(() {
        sentence = "Error during image classification: ${e.toString()}";
        detailedResult = "An error occurred during food detection.";
        _loading = false;
      });
    }
  }

  String _generateDetailedResult(String foodName, double conf, List<Map<String, dynamic>> predictions) {
    final buffer = StringBuffer();
    buffer.writeln("Primary Detection: $foodName");
    buffer.writeln("Confidence: ${(conf * 100).toStringAsFixed(1)}%");
    
    if (predictions.length > 1) {
      buffer.writeln("\nAlternative possibilities:");
      for (int i = 1; i < predictions.length; i++) {
        final pred = predictions[i];
        buffer.writeln("• ${pred['label']}: ${(pred['confidence'] * 100).toStringAsFixed(1)}%");
      }
    }
    
    buffer.writeln("\nConfidence Level: ${_getConfidenceDescription(conf)}");
    
    return buffer.toString();
  }

  String _getConfidenceDescription(double confidence) {
    if (confidence >= 0.8) return 'Very High';
    if (confidence >= 0.6) return 'High';
    if (confidence >= 0.4) return 'Moderate';
    if (confidence >= 0.2) return 'Low';
    return 'Very Low';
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
          title: Text("Food to Text", style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.pinkAccent,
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
                        icon: Icon(Icons.photo_library, color: Colors.white),
                        label: Text("Gallery", style: TextStyle(color: Colors.white)),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent),
                        onPressed: () async {
                          bool confirmed = await showConfirmationDialog(context);
                          if (confirmed) {
                            await _imageSelection(ImageSource.gallery);
                          }
                        },
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.03),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: Icon(Icons.camera_alt, color: Colors.white),
                        label: Text("Camera", style: TextStyle(color: Colors.white)),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent),
                        onPressed: () => _imageSelection(ImageSource.camera),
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
                    color: Colors.pink.shade50,
                    child: Padding(
                      padding: EdgeInsets.all(screenWidth * 0.05),
                      child: Column(
                        children: [
                          CircularProgressIndicator(color: Colors.pinkAccent),
                          SizedBox(height: 16),
                          Text(
                            "Analyzing your food image...",
                            style: TextStyle(
                              color: Colors.pink.shade700,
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
                    color: confidence >= MIN_CONFIDENCE_THRESHOLD ? Colors.pinkAccent : Colors.orange,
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
                  
                  // Detailed detection information
                  if (detailedResult.isNotEmpty)
                    Card(
                      color: Colors.white,
                      elevation: 4,
                      child: Padding(
                        padding: EdgeInsets.all(screenWidth * 0.05),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Detection Details",
                              style: TextStyle(
                                color: Colors.pink.shade700,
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
              onPressed: _readAloud,
              icon: Icon(Icons.volume_up, color: Colors.white),
              label: Text("Read Result", style: TextStyle(color: Colors.white)),
              tooltip: "Read the detected food information aloud",
            )
          : FloatingActionButton(
              backgroundColor: Colors.blue,
              onPressed: () async {
                await _flutterTts.speak("Welcome to FoodSpeak Food Detection! Take a photo or select an image from your gallery to identify food items. The app can detect 36 different types of food with confidence scoring.");
              },
              child: Icon(Icons.info, color: Colors.white),
              tooltip: "App Information",
            ),
      ),
    );
  }

  void _readAloud() async {
    try {
      await _flutterTts.setLanguage("en-US");
      await _flutterTts.setPitch(1.0);
      await _flutterTts.setSpeechRate(0.5);
      
      if (finalResult.isNotEmpty && confidence > 0) {
        String ttsText = "";
        
        if (confidence >= MIN_CONFIDENCE_THRESHOLD) {
          ttsText = "I detected $finalResult with ${(confidence * 100).toStringAsFixed(0)} percent confidence. ";
          
          if (topPredictions.length > 1) {
            ttsText += "Other possible foods include ";
            for (int i = 1; i < min(3, topPredictions.length); i++) {
              if (i > 1) ttsText += ", ";
              ttsText += topPredictions[i]['label'];
              ttsText += " with ${(topPredictions[i]['confidence'] * 100).toStringAsFixed(0)} percent confidence";
            }
            ttsText += ". ";
          }
          
          ttsText += "The confidence level for this detection is ${_getConfidenceDescription(confidence)}.";
        } else {
          ttsText = "I'm not very confident about this detection. My best guess is $finalResult with only ${(confidence * 100).toStringAsFixed(0)} percent confidence. ";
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
      } else {
        await _flutterTts.speak("No food item detected. Please try again with a clear image of food.");
      }
    } catch (e) {
      print('TTS error: $e');
      await _flutterTts.speak("Unable to provide audio feedback.");
    }
  }
}
