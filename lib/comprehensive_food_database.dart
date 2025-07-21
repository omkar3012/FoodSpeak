class ComprehensiveFoodDatabase {
  static const Map<String, Map<String, dynamic>> foodDatabase = {
    "Apple": {
      "name": "Apple Cinnamon Salad",
      "category": "Fruit",
      "nutrition": "Rich in fiber, vitamin C, and antioxidants. Low in calories (95 cal per medium apple).",
      "ingredients": ["Fresh apples", "Mixed greens", "Walnuts", "Cinnamon", "Honey mustard dressing"],
      "recipe": "Dice fresh apples and toss with mixed greens and walnuts. Sprinkle with cinnamon and drizzle with honey mustard dressing. Serve as a refreshing, healthy salad.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "2-3"
    },
    "Banana": {
      "name": "Tropical Banana Smoothie",
      "category": "Fruit", 
      "nutrition": "High in potassium, vitamin B6, and natural sugars. Great for energy (105 cal per medium banana).",
      "ingredients": ["Ripe bananas", "Greek yogurt", "Honey", "Coconut milk", "Ice cubes"],
      "recipe": "Blend ripe bananas with Greek yogurt, honey, and coconut milk. Add ice cubes and blend until smooth. Perfect for breakfast or post-workout.",
      "cookingTime": "5 minutes",
      "difficulty": "Easy",
      "servings": "1-2"
    },
    "Beetroot": {
      "name": "Roasted Beetroot & Goat Cheese Salad",
      "category": "Vegetable",
      "nutrition": "Rich in folate, nitrates, and betalains. Good for heart health (58 cal per cup).",
      "ingredients": ["Fresh beetroot", "Goat cheese", "Arugula", "Balsamic glaze", "Olive oil", "Walnuts"],
      "recipe": "Roast beetroot at 400°F for 45 minutes until tender. Slice and arrange with goat cheese, arugula, and walnuts. Drizzle with balsamic glaze.",
      "cookingTime": "50 minutes",
      "difficulty": "Medium",
      "servings": "2-3"
    },
    "Bell Pepper": {
      "name": "Mediterranean Stuffed Bell Peppers",
      "category": "Vegetable",
      "nutrition": "High in vitamin C, vitamin A, and antioxidants. Low in calories (30 cal per pepper).",
      "ingredients": ["Bell peppers", "Quinoa", "Black beans", "Feta cheese", "Tomatoes", "Herbs"],
      "recipe": "Cut bell peppers in half and remove seeds. Stuff with cooked quinoa, black beans, diced tomatoes, and feta cheese. Bake at 375°F for 25 minutes.",
      "cookingTime": "35 minutes",
      "difficulty": "Medium",
      "servings": "2-4"
    },
    "Cabbage": {
      "name": "Asian Cabbage Stir-Fry",
      "category": "Vegetable",
      "nutrition": "High in vitamin K, vitamin C, and fiber. Very low in calories (22 cal per cup).",
      "ingredients": ["Cabbage", "Soy sauce", "Garlic", "Ginger", "Sesame oil", "Chili flakes"],
      "recipe": "Heat sesame oil in a wok. Add minced garlic and ginger, then shredded cabbage. Stir-fry for 5 minutes, add soy sauce and chili flakes.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "2-3"
    },
    "Capsicum": {
      "name": "Colorful Capsicum Fajitas",
      "category": "Vegetable",
      "nutrition": "Rich in vitamin C, folate, and carotenoids. Supports immune system (30 cal per pepper).",
      "ingredients": ["Mixed capsicum", "Onions", "Lime juice", "Cumin", "Paprika", "Tortillas"],
      "recipe": "Slice capsicum and onions into strips. Sauté with cumin and paprika until tender. Serve in warm tortillas with lime juice.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy",
      "servings": "2-3"
    },
    "Carrot": {
      "name": "Honey Glazed Carrots",
      "category": "Vegetable",
      "nutrition": "High in beta-carotene, fiber, and vitamin K. Good for eye health (25 cal per medium carrot).",
      "ingredients": ["Carrots", "Honey", "Butter", "Thyme", "Salt", "Pepper"],
      "recipe": "Cut carrots into sticks. Sauté in butter, add honey and thyme. Cook until tender and glazed, about 15 minutes.",
      "cookingTime": "20 minutes",
      "difficulty": "Easy",
      "servings": "3-4"
    },
    "Cauliflower": {
      "name": "Spiced Cauliflower Rice",
      "category": "Vegetable",
      "nutrition": "Low in carbs, high in vitamin C and fiber. Great rice substitute (25 cal per cup).",
      "ingredients": ["Cauliflower", "Turmeric", "Cumin", "Onions", "Garlic", "Coconut oil"],
      "recipe": "Pulse cauliflower until rice-like. Sauté onions and garlic, add cauliflower rice and spices. Cook for 8-10 minutes.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy",
      "servings": "3-4"
    },
    "Chilli Pepper": {
      "name": "Spicy Chili Oil",
      "category": "Spice",
      "nutrition": "Contains capsaicin which may boost metabolism and reduce inflammation (18 cal per pepper).",
      "ingredients": ["Dried chili peppers", "Vegetable oil", "Garlic", "Ginger", "Salt"],
      "recipe": "Heat oil gently, add sliced garlic and ginger. Add dried chili peppers and cook on low heat for 10 minutes. Strain and store.",
      "cookingTime": "15 minutes",
      "difficulty": "Medium",
      "servings": "Makes 1 cup"
    },
    "Corn": {
      "name": "Mexican Street Corn Salad",
      "category": "Grain",
      "nutrition": "Good source of fiber, vitamin C, and antioxidants (132 cal per cup).",
      "ingredients": ["Corn kernels", "Lime juice", "Cotija cheese", "Chili powder", "Cilantro", "Mayo"],
      "recipe": "Char corn kernels in a hot pan. Mix with lime juice, crumbled cotija cheese, chili powder, and chopped cilantro.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "3-4"
    },
    "Cucumber": {
      "name": "Greek Cucumber Salad",
      "category": "Vegetable",
      "nutrition": "High water content, low calories. Contains vitamin K and potassium (16 cal per cup).",
      "ingredients": ["Cucumbers", "Red onion", "Feta cheese", "Olive oil", "Lemon juice", "Dill"],
      "recipe": "Slice cucumbers and red onion thinly. Toss with crumbled feta, olive oil, lemon juice, and fresh dill. Chill before serving.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "2-3"
    },
    "Eggplant": {
      "name": "Mediterranean Baba Ganoush",
      "category": "Vegetable",
      "nutrition": "Rich in fiber, antioxidants, and potassium. Low in calories (35 cal per cup).",
      "ingredients": ["Eggplant", "Tahini", "Lemon juice", "Garlic", "Olive oil", "Paprika"],
      "recipe": "Roast whole eggplant until soft. Scoop out flesh and blend with tahini, lemon juice, minced garlic, and olive oil.",
      "cookingTime": "55 minutes",
      "difficulty": "Medium",
      "servings": "4-6"
    },
    "Garlic": {
      "name": "Roasted Garlic Spread",
      "category": "Herb",
      "nutrition": "Contains allicin with antimicrobial properties. Supports heart health (4 cal per clove).",
      "ingredients": ["Garlic bulbs", "Olive oil", "Salt", "Herbs", "Bread"],
      "recipe": "Cut tops off garlic bulbs, drizzle with olive oil. Wrap in foil and roast at 400°F for 30 minutes. Squeeze out soft cloves.",
      "cookingTime": "35 minutes",
      "difficulty": "Easy",
      "servings": "2-4"
    },
    "Ginger": {
      "name": "Fresh Ginger Tea",
      "category": "Herb",
      "nutrition": "Anti-inflammatory properties, aids digestion. May reduce nausea (1 cal per tsp).",
      "ingredients": ["Fresh ginger", "Water", "Honey", "Lemon juice"],
      "recipe": "Slice fresh ginger thinly. Simmer in water for 10 minutes. Strain and add honey and lemon juice to taste.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy",
      "servings": "2 cups"
    },
    "Grapes": {
      "name": "Roasted Grape & Brie Crostini",
      "category": "Fruit",
      "nutrition": "Rich in antioxidants, particularly resveratrol. Good source of vitamin C (62 cal per cup).",
      "ingredients": ["Grapes", "Brie cheese", "Baguette", "Honey", "Rosemary", "Walnuts"],
      "recipe": "Roast grapes with rosemary at 400°F for 20 minutes. Toast baguette, spread with brie, top with roasted grapes and honey.",
      "cookingTime": "25 minutes",
      "difficulty": "Easy",
      "servings": "4-6"
    },
    "Jalepeno": {
      "name": "Jalapeño Poppers",
      "category": "Spice",
      "nutrition": "Contains capsaicin and vitamin C. May boost metabolism (4 cal per pepper).",
      "ingredients": ["Jalapeños", "Cream cheese", "Cheddar cheese", "Bacon", "Breadcrumbs"],
      "recipe": "Halve jalapeños and remove seeds. Fill with cream cheese mixture. Wrap with bacon and bake at 400°F for 20 minutes.",
      "cookingTime": "30 minutes",
      "difficulty": "Medium",
      "servings": "4-6"
    },
    "Kiwi": {
      "name": "Kiwi Fruit Salsa",
      "category": "Fruit",
      "nutrition": "Extremely high in vitamin C, good source of fiber and potassium (61 cal per fruit).",
      "ingredients": ["Kiwi fruit", "Red onion", "Cilantro", "Lime juice", "Jalapeño", "Salt"],
      "recipe": "Dice kiwi fruit and mix with finely chopped red onion, cilantro, minced jalapeño, lime juice, and salt.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "2-3"
    },
    "Lemon": {
      "name": "Lemon Herb Marinade",
      "category": "Fruit",
      "nutrition": "High in vitamin C and citric acid. Aids in iron absorption (17 cal per lemon).",
      "ingredients": ["Lemons", "Olive oil", "Garlic", "Rosemary", "Thyme", "Salt"],
      "recipe": "Combine fresh lemon juice, olive oil, minced garlic, chopped herbs, and salt. Use to marinate proteins for 30+ minutes.",
      "cookingTime": "5 minutes prep",
      "difficulty": "Easy",
      "servings": "Enough for 2 lbs protein"
    },
    "Lettuce": {
      "name": "Asian Lettuce Wraps",
      "category": "Vegetable",
      "nutrition": "Low in calories, good source of vitamin A and folate (5 cal per cup).",
      "ingredients": ["Butter lettuce", "Ground chicken", "Soy sauce", "Ginger", "Water chestnuts", "Green onions"],
      "recipe": "Sauté ground chicken with ginger, soy sauce, and diced water chestnuts. Serve in lettuce cups with green onions.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy",
      "servings": "3-4"
    },
    "Mango": {
      "name": "Tropical Mango Smoothie Bowl",
      "category": "Fruit",
      "nutrition": "Rich in vitamin A, vitamin C, and fiber. Contains digestive enzymes (107 cal per cup).",
      "ingredients": ["Ripe mango", "Coconut milk", "Greek yogurt", "Granola", "Coconut flakes", "Berries"],
      "recipe": "Blend frozen mango chunks with coconut milk and yogurt until thick. Top with granola, coconut flakes, and berries.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "2"
    },
    "Onion": {
      "name": "Caramelized Onion Tart",
      "category": "Vegetable",
      "nutrition": "Contains quercetin and sulfur compounds. May support heart health (46 cal per medium onion).",
      "ingredients": ["Large onions", "Puff pastry", "Gruyere cheese", "Eggs", "Cream", "Thyme"],
      "recipe": "Slowly caramelize sliced onions for 30 minutes. Spread on puff pastry with cheese and egg-cream mixture. Bake at 375°F for 25 minutes.",
      "cookingTime": "60 minutes",
      "difficulty": "Medium",
      "servings": "4-6"
    },
    "Orange": {
      "name": "Orange Glazed Chicken",
      "category": "Fruit",
      "nutrition": "High in vitamin C, folate, and flavonoids. Supports immune system (47 cal per orange).",
      "ingredients": ["Orange juice", "Orange zest", "Chicken thighs", "Soy sauce", "Honey", "Garlic"],
      "recipe": "Marinate chicken in orange juice, soy sauce, and garlic. Pan-sear chicken, then glaze with reduced orange juice and honey mixture.",
      "cookingTime": "35 minutes",
      "difficulty": "Medium",
      "servings": "3-4"
    },
    "Paprika": {
      "name": "Paprika Roasted Potatoes",
      "category": "Spice",
      "nutrition": "Rich in vitamin A and antioxidants. Adds flavor without calories (6 cal per tsp).",
      "ingredients": ["Potatoes", "Paprika", "Olive oil", "Garlic powder", "Salt", "Rosemary"],
      "recipe": "Cut potatoes into chunks, toss with olive oil, paprika, garlic powder, and salt. Roast at 425°F for 35 minutes until crispy.",
      "cookingTime": "40 minutes",
      "difficulty": "Easy",
      "servings": "4-6"
    },
    "Pear": {
      "name": "Poached Pears in Wine",
      "category": "Fruit",
      "nutrition": "Good source of fiber and vitamin C. Contains antioxidants (101 cal per pear).",
      "ingredients": ["Pears", "Red wine", "Cinnamon", "Star anise", "Honey", "Vanilla"],
      "recipe": "Peel pears and poach in red wine with spices for 20 minutes. Reduce the poaching liquid to a syrup and serve.",
      "cookingTime": "35 minutes",
      "difficulty": "Medium",
      "servings": "4"
    },
    "Peas": {
      "name": "Mint Pea Puree",
      "category": "Vegetable",
      "nutrition": "High in protein, fiber, and vitamins A, C, and K (134 cal per cup).",
      "ingredients": ["Fresh peas", "Mint leaves", "Butter", "Cream", "Salt", "Pepper"],
      "recipe": "Blanch fresh peas for 3 minutes, then blend with mint, butter, and cream until smooth. Season with salt and pepper.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "3-4"
    },
    "Pineapple": {
      "name": "Grilled Pineapple with Coconut",
      "category": "Fruit",
      "nutrition": "Contains bromelain enzyme, high in vitamin C and manganese (82 cal per cup).",
      "ingredients": ["Pineapple", "Coconut flakes", "Honey", "Lime juice", "Mint"],
      "recipe": "Slice pineapple into rings, grill for 3 minutes each side. Sprinkle with toasted coconut flakes, drizzle with honey and lime juice.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "3-4"
    },
    "Pomegranate": {
      "name": "Pomegranate Molasses Glaze",
      "category": "Fruit",
      "nutrition": "Extremely high in antioxidants. Anti-inflammatory properties (134 cal per cup seeds).",
      "ingredients": ["Pomegranate juice", "Sugar", "Lemon juice", "Lamb or chicken"],
      "recipe": "Reduce pomegranate juice with sugar and lemon juice until syrupy. Use as glaze for grilled lamb or chicken.",
      "cookingTime": "20 minutes",
      "difficulty": "Medium",
      "servings": "Makes 1/2 cup glaze"
    },
    "Potato": {
      "name": "Garlic Herb Roasted Potatoes",
      "category": "Vegetable",
      "nutrition": "Good source of potassium, vitamin C, and complex carbohydrates (161 cal per medium potato).",
      "ingredients": ["Potatoes", "Garlic", "Rosemary", "Thyme", "Olive oil", "Salt"],
      "recipe": "Cut potatoes into wedges, toss with minced garlic, herbs, olive oil, and salt. Roast at 425°F for 30-35 minutes.",
      "cookingTime": "40 minutes",
      "difficulty": "Easy",
      "servings": "4-6"
    },
    "Raddish": {
      "name": "Pickled Radish Salad",
      "category": "Vegetable",
      "nutrition": "Low in calories, good source of vitamin C and fiber (12 cal per cup).",
      "ingredients": ["Radishes", "Rice vinegar", "Sugar", "Salt", "Sesame oil", "Scallions"],
      "recipe": "Thinly slice radishes, salt for 15 minutes, then rinse. Toss with rice vinegar, sugar, sesame oil, and chopped scallions.",
      "cookingTime": "20 minutes + chilling",
      "difficulty": "Easy",
      "servings": "3-4"
    },
    "Soy beans": {
      "name": "Edamame Hummus",
      "category": "Legume",
      "nutrition": "Complete protein, high in fiber, folate, and isoflavones (189 cal per cup).",
      "ingredients": ["Shelled edamame", "Tahini", "Lemon juice", "Garlic", "Olive oil", "Salt"],
      "recipe": "Steam edamame for 5 minutes, then blend with tahini, lemon juice, garlic, olive oil, and salt until smooth.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy",
      "servings": "4-6"
    },
    "Spinach": {
      "name": "Creamed Spinach",
      "category": "Vegetable",
      "nutrition": "Extremely high in iron, vitamin K, and folate. Rich in antioxidants (7 cal per cup raw).",
      "ingredients": ["Fresh spinach", "Cream", "Garlic", "Nutmeg", "Parmesan cheese", "Butter"],
      "recipe": "Sauté garlic in butter, add spinach until wilted. Add cream and nutmeg, simmer until thickened. Stir in Parmesan cheese.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy",
      "servings": "3-4"
    },
    "Sweetcorn": {
      "name": "Corn Chowder",
      "category": "Grain",
      "nutrition": "Good source of fiber, thiamine, and folate. Provides sustained energy (132 cal per cup).",
      "ingredients": ["Sweet corn", "Potatoes", "Onions", "Cream", "Vegetable broth", "Herbs"],
      "recipe": "Sauté onions, add diced potatoes and corn kernels. Add broth, simmer until tender. Stir in cream and herbs.",
      "cookingTime": "30 minutes",
      "difficulty": "Medium",
      "servings": "4-6"
    },
    "Sweet potato": {
      "name": "Cinnamon Roasted Sweet Potatoes",
      "category": "Vegetable",
      "nutrition": "High in beta-carotene, fiber, and potassium. Lower glycemic index than regular potatoes (112 cal per medium).",
      "ingredients": ["Sweet potatoes", "Cinnamon", "Maple syrup", "Olive oil", "Salt", "Pecans"],
      "recipe": "Cube sweet potatoes, toss with olive oil, cinnamon, maple syrup, and salt. Roast at 400°F for 25 minutes. Top with pecans.",
      "cookingTime": "30 minutes",
      "difficulty": "Easy",
      "servings": "4-6"
    },
    "Tomato": {
      "name": "Caprese Salad",
      "category": "Fruit",
      "nutrition": "Rich in lycopene, vitamin C, and potassium. Lycopene better absorbed when cooked (32 cal per medium).",
      "ingredients": ["Ripe tomatoes", "Fresh mozzarella", "Fresh basil", "Balsamic glaze", "Olive oil", "Salt"],
      "recipe": "Slice tomatoes and mozzarella. Arrange alternating with basil leaves. Drizzle with olive oil and balsamic glaze.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "2-4"
    },
    "Turnip": {
      "name": "Honey Glazed Turnips",
      "category": "Vegetable",
      "nutrition": "Good source of vitamin C, fiber, and potassium. Lower in calories than potatoes (36 cal per cup).",
      "ingredients": ["Young turnips", "Honey", "Butter", "Fresh thyme", "Salt", "Pepper"],
      "recipe": "Peel and quarter turnips. Sauté in butter until tender, about 15 minutes. Add honey and thyme, cook until glazed.",
      "cookingTime": "20 minutes",
      "difficulty": "Easy",
      "servings": "3-4"
    },
    "Watermelon": {
      "name": "Watermelon Feta Salad",
      "category": "Fruit",
      "nutrition": "High water content, contains lycopene and vitamin C. Very low in calories (46 cal per cup).",
      "ingredients": ["Watermelon", "Feta cheese", "Mint leaves", "Lime juice", "Black pepper", "Olive oil"],
      "recipe": "Cube watermelon and arrange with crumbled feta and torn mint leaves. Drizzle with lime juice and olive oil, finish with black pepper.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "4-6"
    }
  };

  static Map<String, dynamic>? getFoodInfo(String foodName) {
    // Case-insensitive lookup
    final key = foodDatabase.keys.firstWhere(
      (k) => k.toLowerCase() == foodName.toLowerCase(),
      orElse: () => '',
    );
    return key.isEmpty ? null : foodDatabase[key];
  }

  static List<String> getAllFoodNames() {
    return foodDatabase.keys.toList();
  }

  static List<String> getFoodsByCategory(String category) {
    return foodDatabase.entries
        .where((entry) => entry.value['category'] == category)
        .map((entry) => entry.key)
        .toList();
  }

  static String getRecipeDescription(String foodName) {
    final food = getFoodInfo(foodName);
    if (food == null) return "Sorry, I don't have a recipe for $foodName yet.";
    
    return "${food['name']}: ${food['recipe']}";
  }

  static String getNutritionalInfo(String foodName) {
    final food = getFoodInfo(foodName);
    if (food == null) return "Nutritional information not available.";
    
    return food['nutrition'];
  }

  static String getFullFoodInfo(String foodName) {
    final food = getFoodInfo(foodName);
    if (food == null) return "Information not available for $foodName.";
    
    final buffer = StringBuffer();
    buffer.writeln("🍽️ Recipe: ${food['name']}");
    buffer.writeln("⏱️ Time: ${food['cookingTime']}");
    buffer.writeln("👥 Serves: ${food['servings']}");
    buffer.writeln("🥗 Category: ${food['category']}");
    buffer.writeln("\n📝 Instructions: ${food['recipe']}");
    buffer.writeln("\n💡 Nutrition: ${food['nutrition']}");
    
    return buffer.toString();
  }
} 