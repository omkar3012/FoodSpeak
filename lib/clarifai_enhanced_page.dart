import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'ai_services/clarifai_workflow_service.dart' as workflow;
import 'enhanced_food_detector.dart' as enhanced;
import 'package:file_picker/file_picker.dart';

class ClarifaiEnhancedPage extends StatefulWidget {
  const ClarifaiEnhancedPage({Key? key}) : super(key: key);

  @override
  State<ClarifaiEnhancedPage> createState() => _ClarifaiEnhancedPageState();
}

class _ClarifaiEnhancedPageState extends State<ClarifaiEnhancedPage> {
  final workflow.ClarifaiWorkflowService _workflowService = workflow.ClarifaiWorkflowService();
  final FlutterTts _flutterTts = FlutterTts();
  final ImagePicker _imagePicker = ImagePicker();

  File? _selectedImage;
  workflow.FoodDetectionResult? _detectionResult;
  bool _isLoading = false;
  String _loadingMessage = 'Preparing...';
  bool _hasApiKey = false;

  @override
  void initState() {
    super.initState();
    _initializeTts();
    _checkApiKey();
  }

  void _initializeTts() async {
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setPitch(1.0);
  }

  void _checkApiKey() async {
    try {
      final apiKey = await _workflowService.getClarifaiApiKey();
      setState(() {
        _hasApiKey = apiKey != null && apiKey.isNotEmpty;
      });
    } catch (e) {
      print('Warning: Could not check API key: $e');
      setState(() {
        _hasApiKey = false;
      });
    }
  }

  Future<void> _pickImageFromCamera() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        maxWidth: 800,
        maxHeight: 600,
        imageQuality: 85,
      );
      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
          _detectionResult = null;
        });
        await _detectFood();
      }
    } catch (e) {
      _showError('Failed to capture image: $e');
    }
  }

  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 800,
        maxHeight: 600,
        imageQuality: 85,
      );
      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
          _detectionResult = null;
        });
        await _detectFood();
      }
    } catch (e) {
      _showError('Failed to select image: $e');
    }
  }

  Future<void> _pickImageFromDrop(File file) async {
    setState(() {
      _selectedImage = file;
      _detectionResult = null;
    });
    await _detectFood();
  }

  Future<void> _detectFood() async {
    if (_selectedImage == null) return;

    setState(() {
      _isLoading = true;
      _loadingMessage = 'Analyzing image...';
    });

    try {
      // Use local detection as fallback
      Future<List<workflow.FoodPrediction>> localDetection(File imageFile) async {
        setState(() {
          _loadingMessage = 'Using local AI model...';
        });
        // For now, return a simple fallback since we don't have the interpreter and labels set up
        return [
          workflow.FoodPrediction(
            name: 'Unknown Food',
            confidence: 0.5,
            category: 'local_fallback',
          )
        ];
      }

      setState(() {
        _loadingMessage = _hasApiKey ? 'Connecting to Clarifai Workflow...' : 'Using local detection...';
      });

      final result = await _workflowService.detectFood(
        _selectedImage!,
        localDetection: localDetection,
      );

      if (result.nutrition != null) {
        setState(() {
          _loadingMessage = 'Getting nutrition data...';
        });
      }

      setState(() {
        _detectionResult = result;
        _isLoading = false;
      });

      // Announce result
      if (result.isReliable) {
        await _speak('Food detected: ${result.foodName} with ${(result.confidence * 100).round()}% confidence');
      } else {
        await _speak('Food detection completed, but confidence is low');
      }

    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      
      // Show specific error messages
      String errorMessage = 'Detection failed: $e';
      if (e.toString().contains('401') || e.toString().contains('Invalid API key')) {
        errorMessage = 'Invalid API key. Please check your Clarifai API key in settings.';
      } else if (e.toString().contains('network') || e.toString().contains('connection')) {
        errorMessage = 'Network error. Please check your internet connection.';
      } else if (e.toString().contains('timeout')) {
        errorMessage = 'Request timed out. Please try again.';
      }
      
      _showError(errorMessage);
    }
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 6),
        action: message.contains('Invalid API key') 
          ? SnackBarAction(
              label: 'Clear Key',
              onPressed: () async {
                await _workflowService.storeClarifaiApiKey('');
                setState(() {
                  _hasApiKey = false;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('API key cleared. Please set a valid key.'),
                    backgroundColor: Colors.blue,
                  ),
                );
              },
            )
          : null,
      ),
    );
  }

  void _showApiKeyDialog() {
    final TextEditingController controller = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Configure Clarifai Workflow API'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Enter your Clarifai API key to enable workflow-based detection:'),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'API Key',
                hintText: 'Paste your Clarifai API key here',
                border: OutlineInputBorder(),
                helperText: 'Get your free API key from clarifai.com',
              ),
              obscureText: true,
            ),
            const SizedBox(height: 16),
            const Text(
              'How to get your free API key:\n'
              '1. Go to clarifai.com and sign up\n'
              '2. Go to "My Account" → "API Keys"\n'
              '3. Create a new API key\n'
              '4. Copy the key and paste it here\n'
              '• 5,000 free requests/month\n'
              '• Workflow-based detection (cost-effective)\n'
              '• Multiple AI models in one call',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (controller.text.isNotEmpty) {
                // Validate API key format (should be a long string)
                if (controller.text.length < 20) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('API key seems too short. Please check your Clarifai API key.'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                  return;
                }
                
                await _workflowService.storeClarifaiApiKey(controller.text);
                setState(() {
                  _hasApiKey = true;
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('API key saved successfully! Try detecting an image now.'),
                    backgroundColor: Colors.green,
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please enter a valid API key.'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workflow Food Detection'),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: Icon(_hasApiKey ? Icons.check_circle : Icons.settings),
            color: _hasApiKey ? Colors.white : Colors.orange,
            onPressed: _showApiKeyDialog,
            tooltip: _hasApiKey ? 'API Configured' : 'Configure API',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Unified Drag-and-drop area for all platforms
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: DragTarget<PlatformFile>(
                onAccept: (file) async {
                  if (file.path != null) {
                    await _pickImageFromDrop(File(file.path!));
                  }
                },
                builder: (context, candidateData, rejectedData) {
                  return GestureDetector(
                    onTap: () async {
                      FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image);
                      if (result != null && result.files.single.path != null) {
                        await _pickImageFromDrop(File(result.files.single.path!));
                      }
                    },
                    child: Container(
                      height: 150,
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        border: Border.all(
                          color: candidateData.isNotEmpty ? Colors.green : Colors.grey,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          candidateData.isNotEmpty
                              ? 'Drop image here!'
                              : 'Drag & drop an image here\nor click to select from files',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.green.shade700,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Image Capture Buttons (all platforms)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : _pickImageFromCamera,
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Take Photo'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : _pickImageFromGallery,
                    icon: const Icon(Icons.photo_library),
                    label: const Text('From Gallery'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isLoading
                        ? null
                        : () async {
                            FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image);
                            if (result != null && result.files.single.path != null) {
                              await _pickImageFromDrop(File(result.files.single.path!));
                            }
                          },
                    icon: const Icon(Icons.upload_file),
                    label: const Text('From Files'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Selected Image
            if (_selectedImage != null)
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    Image.file(
                      _selectedImage!,
                      height: 250,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    if (_isLoading)
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            LoadingAnimationWidget.staggeredDotsWave(
                              color: Colors.green,
                              size: 40,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _loadingMessage,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),

            // Detection Results
            if (_detectionResult != null && !_isLoading)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            _detectionResult!.isReliable ? Icons.verified : Icons.warning,
                            color: _detectionResult!.isReliable ? Colors.green : Colors.orange,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _detectionResult!.foodName,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => _speak(
                              'Detected ${_detectionResult!.foodName} with ${(_detectionResult!.confidence * 100).round()}% confidence using ${_detectionResult!.source}',
                            ),
                            icon: const Icon(Icons.volume_up),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Confidence: ${(_detectionResult!.confidence * 100).round()}%',
                        style: TextStyle(
                          fontSize: 16,
                          color: _detectionResult!.isReliable ? Colors.green : Colors.orange,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        'Source: ${_detectionResult!.source}',
                        style: const TextStyle(fontSize: 14, color: Colors.grey),
                      ),

                      // Nutrition Information
                      if (_detectionResult!.nutrition != null) ...[
                        const SizedBox(height: 16),
                        const Text(
                          'Nutritional Information (per 100g)',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        _buildNutritionRow('Calories', '${_detectionResult!.nutrition!.calories.round()}'),
                        _buildNutritionRow('Protein', '${_detectionResult!.nutrition!.protein.toStringAsFixed(1)}g'),
                        _buildNutritionRow('Carbs', '${_detectionResult!.nutrition!.carbs.toStringAsFixed(1)}g'),
                        _buildNutritionRow('Fat', '${_detectionResult!.nutrition!.fat.toStringAsFixed(1)}g'),
                        if (_detectionResult!.nutrition!.fiber > 0)
                          _buildNutritionRow('Fiber', '${_detectionResult!.nutrition!.fiber.toStringAsFixed(1)}g'),
                      ],

                      // Recipe Information
                      if (_detectionResult!.recipe != null) ...[
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            const Text(
                              'Recipe Suggestion',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () => _speak(
                                'Recipe for ${_detectionResult!.recipe!.title}. '
                                'Cooking time: ${_detectionResult!.recipe!.cookingTime} minutes. '
                                'Difficulty: ${_detectionResult!.recipe!.difficulty}',
                              ),
                              icon: const Icon(Icons.volume_up),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _detectionResult!.recipe!.title,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.timer, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 4),
                            Text('${_detectionResult!.recipe!.cookingTime} min'),
                            const SizedBox(width: 16),
                            Icon(Icons.signal_cellular_alt, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 4),
                            Text(_detectionResult!.recipe!.difficulty),
                            const SizedBox(width: 16),
                            Icon(Icons.people, size: 16, color: Colors.grey[600]),
                            const SizedBox(width: 4),
                            Text('${_detectionResult!.recipe!.servings} servings'),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildNutritionRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _workflowService.dispose();
    _flutterTts.stop();
    super.dispose();
  }
} 