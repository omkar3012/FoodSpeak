import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../enhanced_food_detector.dart';

class ApiKeyManager extends StatefulWidget {
  const ApiKeyManager({Key? key}) : super(key: key);

  @override
  State<ApiKeyManager> createState() => _ApiKeyManagerState();
}

class _ApiKeyManagerState extends State<ApiKeyManager> {
  final _formKey = GlobalKey<FormState>();
  final _storage = const FlutterSecureStorage();
  
  final _googleVisionController = TextEditingController();
  final _clarifaiController = TextEditingController();
  final _edamamController = TextEditingController();
  final _spoonacularController = TextEditingController();
  
  bool _isLoading = false;
  bool _showKeys = false;

  @override
  void initState() {
    super.initState();
    _loadExistingKeys();
  }

  Future<void> _loadExistingKeys() async {
    setState(() => _isLoading = true);
    
    try {
      final googleKey = await _storage.read(key: 'google_vision_api_key') ?? '';
      final clarifaiKey = await _storage.read(key: 'clarifai_api_key') ?? '';
      final edamamKey = await _storage.read(key: 'edamam_api_key') ?? '';
      final spoonacularKey = await _storage.read(key: 'spoonacular_api_key') ?? '';
      
      setState(() {
        _googleVisionController.text = googleKey.isNotEmpty ? '••••••••' : '';
        _clarifaiController.text = clarifaiKey.isNotEmpty ? '••••••••' : '';
        _edamamController.text = edamamKey.isNotEmpty ? '••••••••' : '';
        _spoonacularController.text = spoonacularKey.isNotEmpty ? '••••••••' : '';
      });
    } catch (e) {
      print('Error loading keys: $e');
    }
    
    setState(() => _isLoading = false);
  }

  Future<void> _saveApiKeys() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      // Store API keys directly using secure storage
      if (_googleVisionController.text.trim().isNotEmpty && !_googleVisionController.text.contains('••')) {
        await _storage.write(key: 'google_vision_api_key', value: _googleVisionController.text.trim());
      }
      if (_clarifaiController.text.trim().isNotEmpty && !_clarifaiController.text.contains('••')) {
        await _storage.write(key: 'clarifai_api_key', value: _clarifaiController.text.trim());
      }
      if (_edamamController.text.trim().isNotEmpty && !_edamamController.text.contains('••')) {
        await _storage.write(key: 'edamam_api_key', value: _edamamController.text.trim());
      }
      if (_spoonacularController.text.trim().isNotEmpty && !_spoonacularController.text.contains('••')) {
        await _storage.write(key: 'spoonacular_api_key', value: _spoonacularController.text.trim());
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('API keys saved successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      await _loadExistingKeys();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error saving keys: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI API Configuration'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(_showKeys ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _showKeys = !_showKeys),
            tooltip: _showKeys ? 'Hide API Keys' : 'Show API Keys',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            const Icon(Icons.info, color: Colors.blue, size: 48),
                            const SizedBox(height: 16),
                            const Text(
                              'Enhanced AI Food Detection',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Configure free tier API keys to enable cloud-based AI food detection with much higher accuracy and comprehensive nutritional information.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    _buildApiKeySection(
                      title: 'Google Vision API',
                      subtitle: 'Free: 1,000 requests/month',
                      controller: _googleVisionController,
                      icon: Icons.visibility,
                      color: Colors.blue,
                      helpUrl: 'https://cloud.google.com/vision/docs/setup',
                    ),
                    
                    const SizedBox(height: 16),
                    
                    _buildApiKeySection(
                      title: 'Clarifai Food Detection',
                      subtitle: 'Free: 5,000 operations/month',
                      controller: _clarifaiController,
                      icon: Icons.restaurant,
                      color: Colors.orange,
                      helpUrl: 'https://clarifai.com/pricing',
                    ),
                    
                    const SizedBox(height: 16),
                    
                    _buildApiKeySection(
                      title: 'Edamam Nutrition API',
                      subtitle: 'Free: 5,000 requests/month',
                      controller: _edamamController,
                      icon: Icons.local_dining,
                      color: Colors.green,
                      helpUrl: 'https://developer.edamam.com/food-database-api',
                    ),
                    
                    const SizedBox(height: 16),
                    
                    _buildApiKeySection(
                      title: 'Spoonacular Recipe API',
                      subtitle: 'Free: 150 requests/day',
                      controller: _spoonacularController,
                      icon: Icons.book,
                      color: Colors.purple,
                      helpUrl: 'https://spoonacular.com/food-api/pricing',
                    ),
                    
                    const SizedBox(height: 32),
                    
                    ElevatedButton.icon(
                      onPressed: _isLoading ? null : _saveApiKeys,
                      icon: const Icon(Icons.save),
                      label: const Text('Save API Keys'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    Card(
                      color: Colors.amber.shade50,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            const Icon(Icons.security, color: Colors.amber),
                            const SizedBox(height: 8),
                            const Text(
                              'Security Notice',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'API keys are stored securely on your device using encrypted storage. They are never transmitted to our servers.',
                              style: TextStyle(fontSize: 12),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildApiKeySection({
    required String title,
    required String subtitle,
    required TextEditingController controller,
    required IconData icon,
    required Color color,
    required String helpUrl,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => _showApiHelp(title, helpUrl),
                  child: const Text('Get Key'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: controller,
              obscureText: !_showKeys && !controller.text.contains('••'),
              decoration: InputDecoration(
                hintText: 'Enter your $title key',
                border: const OutlineInputBorder(),
                prefixIcon: Icon(Icons.key, color: color),
                suffixIcon: controller.text.isNotEmpty
                    ? Icon(Icons.check_circle, color: Colors.green)
                    : null,
              ),
              validator: (value) {
                // Optional validation - keys are not required
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showApiHelp(String apiName, String helpUrl) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Get $apiName'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('To get your free $apiName key:'),
            const SizedBox(height: 8),
            const Text('1. Visit the official website'),
            const Text('2. Create a free account'),
            const Text('3. Navigate to API keys section'),
            const Text('4. Generate a new API key'),
            const Text('5. Copy and paste it here'),
            const SizedBox(height: 16),
            Text(
              'URL: $helpUrl',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.blue,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _googleVisionController.dispose();
    _clarifaiController.dispose();
    _edamamController.dispose();
    _spoonacularController.dispose();
    super.dispose();
  }
} 