import 'dart:io';
import 'dart:math';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:flutter/services.dart';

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

class EnhancedFoodDetector {
  static const double MIN_CONFIDENCE_THRESHOLD = 0.3;
  static const int TOP_PREDICTIONS_COUNT = 3;
  static const int INPUT_SIZE = 128;
  
  static Future<img.Image?> preprocessImage(File imageFile) async {
    try {
      // Read and decode image
      final bytes = await imageFile.readAsBytes();
      img.Image? image = img.decodeImage(bytes);
      if (image == null) return null;

      // Enhance image quality
      image = img.adjustColor(image, brightness: 1.1, contrast: 1.1);
      
      // Resize to model requirements
      image = img.copyResize(
        image, 
        width: INPUT_SIZE, 
        height: INPUT_SIZE,
        interpolation: img.Interpolation.cubic
      );

      return image;
    } catch (e) {
      print('Image preprocessing error: $e');
      return null;
    }
  }

  static List<double> imageToInputArray(img.Image image) {
    final inputData = <double>[];
    
    for (int y = 0; y < image.height; y++) {
      for (int x = 0; x < image.width; x++) {
        final pixel = image.getPixel(x, y);
        
        // Extract RGB values and normalize to [-1, 1]
        final r = pixel.r.toDouble();
        final g = pixel.g.toDouble();
        final b = pixel.b.toDouble();
        
        inputData.addAll([
          (r / 127.5) - 1.0,
          (g / 127.5) - 1.0,
          (b / 127.5) - 1.0,
        ]);
      }
    }
    
    return inputData;
  }

  static List<double> applySoftmax(List<double> logits) {
    final maxVal = logits.reduce(max);
    final expValues = logits.map((x) => exp(x - maxVal)).toList();
    final sumExp = expValues.reduce((a, b) => a + b);
    return expValues.map((x) => x / sumExp).toList();
  }

  static Future<FoodDetectionResult> classifyImage(
    File imageFile,
    Interpreter interpreter,
    List<String> labels,
  ) async {
    try {
      // Preprocess image
      final processedImage = await preprocessImage(imageFile);
      if (processedImage == null) {
        throw Exception('Failed to preprocess image');
      }

      // Convert to input array
      final inputData = imageToInputArray(processedImage);
      
      // Prepare input and output tensors
      final input = [inputData];
      final output = List.filled(1, List.filled(labels.length, 0.0));

      // Run inference
      interpreter.run(input, output);

      // Apply softmax to get probabilities
      final probabilities = applySoftmax(output[0].cast<double>());

      // Get top predictions
      final predictions = <Map<String, dynamic>>[];
      for (int i = 0; i < probabilities.length; i++) {
        if (i < labels.length) {
          predictions.add({
            'label': labels[i].trim(),
            'confidence': probabilities[i],
            'index': i,
          });
        }
      }

      // Sort by confidence
      predictions.sort((a, b) => b['confidence'].compareTo(a['confidence']));

      // Get top predictions
      final topPredictions = predictions.take(TOP_PREDICTIONS_COUNT).toList();
      
      // Determine if result is reliable
      final topConfidence = topPredictions.first['confidence'];
      final isReliable = topConfidence >= MIN_CONFIDENCE_THRESHOLD;

      return FoodDetectionResult(
        foodName: topPredictions.first['label'],
        confidence: topConfidence,
        topPredictions: topPredictions,
        isReliable: isReliable,
      );

    } catch (e) {
      print('Classification error: $e');
      return FoodDetectionResult(
        foodName: 'Unknown',
        confidence: 0.0,
        topPredictions: [],
        isReliable: false,
      );
    }
  }

  static String getConfidenceDescription(double confidence) {
    if (confidence >= 0.8) return 'Very Confident';
    if (confidence >= 0.6) return 'Confident';
    if (confidence >= 0.4) return 'Somewhat Confident';
    if (confidence >= 0.2) return 'Low Confidence';
    return 'Very Low Confidence';
  }

  static String generateDetailedResult(FoodDetectionResult result) {
    if (!result.isReliable) {
      return 'Unable to reliably identify the food item. Please try with a clearer image or better lighting.';
    }

    final buffer = StringBuffer();
    buffer.write('Primary Detection: ${result.foodName} ');
    buffer.write('(${(result.confidence * 100).toStringAsFixed(1)}% confidence)\n');
    
    if (result.topPredictions.length > 1) {
      buffer.write('\nAlternative possibilities:\n');
      for (int i = 1; i < result.topPredictions.length; i++) {
        final pred = result.topPredictions[i];
        buffer.write('• ${pred['label']}: ${(pred['confidence'] * 100).toStringAsFixed(1)}%\n');
      }
    }

    return buffer.toString();
  }
} 