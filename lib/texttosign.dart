import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart'; // Import for TTS
import 'package:flutter/cupertino.dart';

class MyCustomForm extends StatefulWidget {
  const MyCustomForm({Key? key}) : super(key: key);

  @override
  _MyCustomFormState createState() => _MyCustomFormState();
}

class _MyCustomFormState extends State<MyCustomForm> {
  final myController = TextEditingController();
  String input = '_';
  List<String> result = [];
  final FlutterTts _flutterTts = FlutterTts(); // TTS instance
  String suggested_recipe = "";
  String result_img = "";
  final Map<String, Map<String, dynamic>> recipes = {
    "Apple": {
      "name": "Apple Salad",
      "ingredients": [
        "Apples",
        "Mixed greens",
        "Walnuts",
        "Honey mustard dressing"
      ],
      "steps": [
        "Dice apples and toss with mixed greens and walnuts. Drizzle with honey mustard dressing. Serve as a light, refreshing salad."
      ]
    },
    "Banana": {
      "name": "Banana Smoothie",
      "ingredients": ["Banana", "Milk or yogurt", "Honey", "Ice cubes"],
      "steps": [
        "Blend the banana, milk (or yogurt), honey, and ice cubes. Enjoy a quick and healthy smoothie."
      ]
    },
    "Beetroot": {
      "name": "Roasted Beetroot Salad",
      "ingredients": ["Beetroot", "Feta cheese", "Arugula", "Balsamic glaze"],
      "steps": [
        "Roast beetroot until tender, then slice. Toss with feta cheese, arugula, and balsamic glaze."
      ]
    },
    "Bell Pepper": {
      "name": "Stuffed Bell Peppers",
      "ingredients": ["Bell peppers", "Rice", "Beans", "Cheese"],
      "steps": [
        "Cut bell peppers in half and remove seeds. Stuff with a mix of rice, beans,and cheese. Bake at 350°F for 20 minutes."
      ]
    },
    "Cabbage": {
      "name": "Cabbage Stir-Fry",
      "ingredients": ["Cabbage", "Soy sauce", "Garlic", "Chili flakes"],
      "steps": [
        "Stir-fry shredded cabbage with soy sauce, garlic, and chili flakes. Serve as a side dish."
      ]
    },
    // Add the remaining recipes in a similar format
  };

  @override
  void dispose() {
    myController.dispose();
    _flutterTts.stop(); // Ensure TTS stops when disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get screen size to adjust sizes dynamically
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        centerTitle: true,
        title: Text(
          "Recipe Lookup",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.west,
            color: Colors.white,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: Card(
              child: Padding(
                padding: EdgeInsets.all(screenWidth * 0.05),
                child: TextField(
                  controller: myController,
                  enableSuggestions: true,
                  decoration: InputDecoration(
                    hintText: "Enter the recipe you're looking for",
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: TextButton(
                onPressed: () {
                  setState(() {
                    input = myController.text;
                    try {
                      print("Taking input of $input");
                      result_img = "assets/images/$input";
                      suggested_recipe = recipes[input]?['steps'][0];
                      print(
                          "Identified $input and suggested $suggested_recipe");
                      _readAloud("You entered the food item $input");
                      _readAloud("I found this recipe online.");
                      _readAloud(suggested_recipe);
                    } catch (e) {
                      print("No recipe found");
                      _readAloud("Sorry I couldn't find a matching recipe.");
                    }
                    // Call TTS to read aloud the input
                  });
                },
                child: Text(
                  "Enter",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: ListView.builder(
              itemBuilder: (BuildContext context, index) {
                return Container(
                  child: Image.asset(result_img),
                );
              },
              itemCount: result.length,
              padding: EdgeInsets.all(screenWidth * 0.05),
              scrollDirection: Axis.horizontal,
            ),
          ),
        ],
      ),
    );
  }

  // Read aloud the input recipe using TTS
  void _readAloud(String text) async {
    if (text.isNotEmpty) {
      await _flutterTts.setLanguage("en-US");
      await _flutterTts.setPitch(1.0);
      await _flutterTts.setSpeechRate(0.5);
      await _flutterTts.speak(text);
    } else {
      await _flutterTts.speak("No recipe entered.");
    }
  }
}
