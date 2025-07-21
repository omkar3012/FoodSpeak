class FoodDatabase {
  static const Map<String, Map<String, dynamic>> foods = {
    "Apple": {
      "name": "Apple Cinnamon Salad",
      "category": "Fruit",
      "nutrition": "Rich in fiber, vitamin C, and antioxidants. Low in calories.",
      "ingredients": ["Fresh apples", "Mixed greens", "Walnuts", "Cinnamon", "Honey mustard dressing"],
      "recipe": "Dice fresh apples and toss with mixed greens and walnuts. Sprinkle with cinnamon and drizzle with honey mustard dressing. Serve as a refreshing, healthy salad.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "2-3",
      "tips": "Choose firm, crisp apples. Add lemon juice to prevent browning."
    },
    "Banana": {
      "name": "Tropical Banana Smoothie",
      "category": "Fruit",
      "nutrition": "High in potassium, vitamin B6, and natural sugars. Great for energy.",
      "ingredients": ["Ripe bananas", "Greek yogurt", "Honey", "Coconut milk", "Ice cubes"],
      "recipe": "Blend ripe bananas with Greek yogurt, honey, and coconut milk. Add ice cubes and blend until smooth. Perfect for breakfast or post-workout.",
      "cookingTime": "5 minutes",
      "difficulty": "Easy",
      "servings": "1-2",
      "tips": "Use overripe bananas for extra sweetness. Freeze bananas for thicker smoothies."
    },
    "Beetroot": {
      "name": "Roasted Beetroot & Goat Cheese Salad",
      "category": "Vegetable",
      "nutrition": "Rich in folate, nitrates, and betalains. Good for heart health.",
      "ingredients": ["Fresh beetroot", "Goat cheese", "Arugula", "Balsamic glaze", "Olive oil", "Walnuts"],
      "recipe": "Roast beetroot at 400°F for 45 minutes until tender. Slice and arrange with goat cheese, arugula, and walnuts. Drizzle with balsamic glaze and olive oil.",
      "cookingTime": "50 minutes",
      "difficulty": "Medium",
      "servings": "2-3",
      "tips": "Wear gloves when handling beetroot to avoid staining. Can be roasted ahead of time."
    },
    "Bell Pepper": {
      "name": "Mediterranean Stuffed Bell Peppers",
      "category": "Vegetable",
      "nutrition": "High in vitamin C, vitamin A, and antioxidants. Low in calories.",
      "ingredients": ["Bell peppers", "Quinoa", "Black beans", "Feta cheese", "Tomatoes", "Herbs"],
      "recipe": "Cut bell peppers in half and remove seeds. Stuff with a mixture of cooked quinoa, black beans, diced tomatoes, and feta cheese. Bake at 375°F for 25 minutes.",
      "cookingTime": "35 minutes",
      "difficulty": "Medium",
      "servings": "2-4",
      "tips": "Pre-cook peppers for 5 minutes for easier eating. Any color pepper works well."
    },
    "Cabbage": {
      "name": "Asian Cabbage Stir-Fry",
      "category": "Vegetable",
      "nutrition": "High in vitamin K, vitamin C, and fiber. Very low in calories.",
      "ingredients": ["Cabbage", "Soy sauce", "Garlic", "Ginger", "Sesame oil", "Chili flakes"],
      "recipe": "Heat sesame oil in a wok. Add minced garlic and ginger, then add shredded cabbage. Stir-fry for 5 minutes, add soy sauce and chili flakes. Serve hot.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "2-3",
      "tips": "Don't overcook to maintain crunch. Add protein like tofu or chicken for a complete meal."
    },
    "Capsicum": {
      "name": "Colorful Capsicum Fajitas",
      "category": "Vegetable",
      "nutrition": "Rich in vitamin C, folate, and carotenoids. Good for immune system.",
      "ingredients": ["Mixed capsicum", "Onions", "Lime juice", "Cumin", "Paprika", "Tortillas"],
      "recipe": "Slice capsicum and onions into strips. Sauté with cumin and paprika until tender. Serve in warm tortillas with lime juice and your favorite toppings.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy",
      "servings": "2-3",
      "tips": "Use a mix of colored capsicum for visual appeal. Great with avocado and salsa."
    },
    "Carrot": {
      "name": "Honey Glazed Carrots",
      "category": "Vegetable",
      "nutrition": "High in beta-carotene, fiber, and vitamin K. Good for eye health.",
      "ingredients": ["Carrots", "Honey", "Butter", "Thyme", "Salt", "Pepper"],
      "recipe": "Cut carrots into sticks. Sauté in butter, add honey and thyme. Cook until tender and glazed, about 15 minutes. Season with salt and pepper.",
      "cookingTime": "20 minutes",
      "difficulty": "Easy",
      "servings": "3-4",
      "tips": "Cut carrots uniformly for even cooking. Baby carrots work well too."
    },
    "Cauliflower": {
      "name": "Spiced Cauliflower Rice",
      "category": "Vegetable",
      "nutrition": "Low in carbs, high in vitamin C and fiber. Great rice substitute.",
      "ingredients": ["Cauliflower", "Turmeric", "Cumin", "Onions", "Garlic", "Coconut oil"],
      "recipe": "Pulse cauliflower in food processor until rice-like. Sauté onions and garlic in coconut oil, add cauliflower rice and spices. Cook for 8-10 minutes.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy",
      "servings": "3-4",
      "tips": "Don't overcook to avoid mushiness. Add frozen peas for color and nutrition."
    },
    "Chilli Pepper": {
      "name": "Spicy Chili Oil",
      "category": "Spice",
      "nutrition": "Contains capsaicin, which may boost metabolism and reduce inflammation.",
      "ingredients": ["Dried chili peppers", "Vegetable oil", "Garlic", "Ginger", "Salt"],
      "recipe": "Heat oil gently, add sliced garlic and ginger. Add dried chili peppers and cook on low heat for 10 minutes. Strain and store in a clean jar.",
      "cookingTime": "15 minutes",
      "difficulty": "Medium",
      "servings": "Makes 1 cup",
      "tips": "Use gloves when handling chilies. Store in refrigerator for up to 3 months."
    },
    "Corn": {
      "name": "Mexican Street Corn Salad",
      "category": "Grain",
      "nutrition": "Good source of fiber, vitamin C, and antioxidants like lutein.",
      "ingredients": ["Corn kernels", "Lime juice", "Cotija cheese", "Chili powder", "Cilantro", "Mayo"],
      "recipe": "Char corn kernels in a hot pan. Mix with lime juice, crumbled cotija cheese, chili powder, chopped cilantro, and a touch of mayo. Serve warm or cold.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "3-4",
      "tips": "Fresh corn works best, but frozen corn can be used. Add jalapeños for extra heat."
    },
    "Cucumber": {
      "name": "Greek Cucumber Salad",
      "category": "Vegetable",
      "nutrition": "High water content, low calories. Contains vitamin K and potassium.",
      "ingredients": ["Cucumbers", "Red onion", "Feta cheese", "Olive oil", "Lemon juice", "Dill"],
      "recipe": "Slice cucumbers and red onion thinly. Toss with crumbled feta, olive oil, lemon juice, and fresh dill. Chill for 30 minutes before serving.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "2-3",
      "tips": "Salt cucumbers and drain for 15 minutes to remove excess water. Use English cucumbers for fewer seeds."
    },
    "Eggplant": {
      "name": "Mediterranean Baba Ganoush",
      "category": "Vegetable",
      "nutrition": "Rich in fiber, antioxidants, and potassium. Low in calories.",
      "ingredients": ["Eggplant", "Tahini", "Lemon juice", "Garlic", "Olive oil", "Paprika"],
      "recipe": "Roast whole eggplant at 400°F for 45 minutes until soft. Scoop out flesh and blend with tahini, lemon juice, minced garlic, and olive oil. Garnish with paprika.",
      "cookingTime": "55 minutes",
      "difficulty": "Medium",
      "servings": "4-6",
      "tips": "Pierce eggplant before roasting. Serve with pita bread or vegetables."
    },
    "Garlic": {
      "name": "Roasted Garlic Spread",
      "category": "Herb",
      "nutrition": "Contains allicin, which has antimicrobial and heart-healthy properties.",
      "ingredients": ["Garlic bulbs", "Olive oil", "Salt", "Herbs", "Bread"],
      "recipe": "Cut tops off garlic bulbs, drizzle with olive oil and salt. Wrap in foil and roast at 400°F for 30 minutes. Squeeze out soft cloves and spread on bread.",
      "cookingTime": "35 minutes",
      "difficulty": "Easy",
      "servings": "2-4",
      "tips": "Roasted garlic becomes sweet and mild. Store in refrigerator for up to a week."
    },
    "Ginger": {
      "name": "Fresh Ginger Tea",
      "category": "Herb",
      "nutrition": "Anti-inflammatory properties, aids digestion, may reduce nausea.",
      "ingredients": ["Fresh ginger", "Water", "Honey", "Lemon juice"],
      "recipe": "Slice fresh ginger thinly. Simmer in water for 10 minutes. Strain and add honey and lemon juice to taste. Serve hot or cold.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy",
      "servings": "2 cups",
      "tips": "Peel ginger with a spoon edge. Adjust ginger amount based on desired strength."
    },
    "Grapes": {
      "name": "Roasted Grape & Brie Crostini",
      "category": "Fruit",
      "nutrition": "Rich in antioxidants, particularly resveratrol. Good source of vitamin C.",
      "ingredients": ["Grapes", "Brie cheese", "Baguette", "Honey", "Rosemary", "Walnuts"],
      "recipe": "Roast grapes with rosemary at 400°F for 20 minutes. Toast baguette slices, spread with brie, top with roasted grapes, honey, and chopped walnuts.",
      "cookingTime": "25 minutes",
      "difficulty": "Easy",
      "servings": "4-6",
      "tips": "Use a mix of red and green grapes. Serve immediately while cheese is soft."
    },
    "Jalepeno": {
      "name": "Jalapeño Poppers",
      "category": "Spice",
      "nutrition": "Contains capsaicin and vitamin C. May boost metabolism.",
      "ingredients": ["Jalapeños", "Cream cheese", "Cheddar cheese", "Bacon", "Breadcrumbs"],
      "recipe": "Halve jalapeños and remove seeds. Fill with cream cheese and cheddar mixture. Wrap with bacon and bake at 400°F for 20 minutes until crispy.",
      "cookingTime": "30 minutes",
      "difficulty": "Medium",
      "servings": "4-6",
      "tips": "Wear gloves when handling jalapeños. For milder flavor, remove all seeds and membranes."
    },
    "Kiwi": {
      "name": "Kiwi Fruit Salsa",
      "category": "Fruit",
      "nutrition": "Extremely high in vitamin C, good source of fiber and potassium.",
      "ingredients": ["Kiwi fruit", "Red onion", "Cilantro", "Lime juice", "Jalapeño", "Salt"],
      "recipe": "Dice kiwi fruit and mix with finely chopped red onion, cilantro, minced jalapeño, lime juice, and a pinch of salt. Serve with grilled fish or chips.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "2-3",
      "tips": "Choose ripe but firm kiwis. The salsa is best served fresh within a few hours."
    },
    "Lemon": {
      "name": "Lemon Herb Marinade",
      "category": "Fruit",
      "nutrition": "High in vitamin C and citric acid. Aids in iron absorption.",
      "ingredients": ["Lemons", "Olive oil", "Garlic", "Rosemary", "Thyme", "Salt"],
      "recipe": "Combine fresh lemon juice, olive oil, minced garlic, chopped herbs, and salt. Use to marinate chicken, fish, or vegetables for at least 30 minutes.",
      "cookingTime": "5 minutes prep",
      "difficulty": "Easy",
      "servings": "Enough for 2 lbs protein",
      "tips": "Zest the lemon before juicing for extra flavor. Don't marinate fish too long as acid will 'cook' it."
    },
    "Lettuce": {
      "name": "Asian Lettuce Wraps",
      "category": "Vegetable",
      "nutrition": "Low in calories, good source of vitamin A and folate.",
      "ingredients": ["Butter lettuce", "Ground chicken", "Soy sauce", "Ginger", "Water chestnuts", "Green onions"],
      "recipe": "Sauté ground chicken with ginger, soy sauce, and diced water chestnuts. Serve in lettuce cups and garnish with chopped green onions.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy",
      "servings": "3-4",
      "tips": "Use large, intact lettuce leaves. Chill lettuce beforehand for extra crispness."
    },
    "Mango": {
      "name": "Tropical Mango Smoothie Bowl",
      "category": "Fruit",
      "nutrition": "Rich in vitamin A, vitamin C, and fiber. Contains enzymes that aid digestion.",
      "ingredients": ["Ripe mango", "Coconut milk", "Greek yogurt", "Granola", "Coconut flakes", "Berries"],
      "recipe": "Blend frozen mango chunks with coconut milk and yogurt until thick. Pour into bowls and top with granola, coconut flakes, and fresh berries.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "2",
      "tips": "Freeze mango chunks ahead of time for the perfect consistency. Add honey if mangoes aren't sweet enough."
    },
    "Onion": {
      "name": "Caramelized Onion Tart",
      "category": "Vegetable",
      "nutrition": "Contains quercetin and sulfur compounds. May support heart health.",
      "ingredients": ["Large onions", "Puff pastry", "Gruyere cheese", "Eggs", "Cream", "Thyme"],
      "recipe": "Slowly caramelize sliced onions for 30 minutes. Spread on puff pastry, top with cheese and egg-cream mixture. Bake at 375°F for 25 minutes.",
      "cookingTime": "60 minutes",
      "difficulty": "Medium",
      "servings": "4-6",
      "tips": "Don't rush the caramelization process. Sweet onions work best for this recipe."
    },
    "Orange": {
      "name": "Orange Glazed Chicken",
      "category": "Fruit",
      "nutrition": "High in vitamin C, folate, and flavonoids. Supports immune system.",
      "ingredients": ["Orange juice", "Orange zest", "Chicken thighs", "Soy sauce", "Honey", "Garlic"],
      "recipe": "Marinate chicken in orange juice, soy sauce, and garlic. Pan-sear chicken, then glaze with reduced orange juice, honey, and zest mixture.",
      "cookingTime": "35 minutes",
      "difficulty": "Medium",
      "servings": "3-4",
      "tips": "Use fresh orange juice for best flavor. Don't overcook chicken to keep it juicy."
    },
    "Paprika": {
      "name": "Paprika Roasted Potatoes",
      "category": "Spice",
      "nutrition": "Rich in vitamin A and antioxidants. Adds flavor without calories.",
      "ingredients": ["Potatoes", "Paprika", "Olive oil", "Garlic powder", "Salt", "Rosemary"],
      "recipe": "Cut potatoes into chunks, toss with olive oil, paprika, garlic powder, and salt. Roast at 425°F for 35 minutes until crispy and golden.",
      "cookingTime": "40 minutes",
      "difficulty": "Easy",
      "servings": "4-6",
      "tips": "Soak cut potatoes in water for 30 minutes for extra crispiness. Don't overcrowd the pan."
    },
    "Pear": {
      "name": "Poached Pears in Wine",
      "category": "Fruit",
      "nutrition": "Good source of fiber and vitamin C. Contains antioxidants.",
      "ingredients": ["Pears", "Red wine", "Cinnamon", "Star anise", "Honey", "Vanilla"],
      "recipe": "Peel pears and poach in red wine with cinnamon, star anise, honey, and vanilla for 20 minutes. Reduce the poaching liquid to a syrup and serve.",
      "cookingTime": "35 minutes",
      "difficulty": "Medium",
      "servings": "4",
      "tips": "Choose firm pears that aren't fully ripe. Serve with vanilla ice cream or whipped cream."
    },
    "Peas": {
      "name": "Mint Pea Puree",
      "category": "Vegetable",
      "nutrition": "High in protein, fiber, and vitamins A, C, and K.",
      "ingredients": ["Fresh peas", "Mint leaves", "Butter", "Cream", "Salt", "Pepper"],
      "recipe": "Blanch fresh peas for 3 minutes, then blend with mint, butter, and cream until smooth. Season with salt and pepper. Serve as a side dish.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "3-4",
      "tips": "Frozen peas work well too. Add lemon zest for extra brightness."
    },
    "Pineapple": {
      "name": "Grilled Pineapple with Coconut",
      "category": "Fruit",
      "nutrition": "Contains bromelain enzyme, high in vitamin C and manganese.",
      "ingredients": ["Pineapple", "Coconut flakes", "Honey", "Lime juice", "Mint"],
      "recipe": "Slice pineapple into rings, grill for 3 minutes each side. Sprinkle with toasted coconut flakes, drizzle with honey and lime juice, garnish with mint.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "3-4",
      "tips": "Choose a ripe pineapple with golden color. Great as dessert or side dish with grilled meats."
    },
    "Pomegranate": {
      "name": "Pomegranate Molasses Glaze",
      "category": "Fruit",
      "nutrition": "Extremely high in antioxidants, particularly punicalagins and anthocyanins.",
      "ingredients": ["Pomegranate juice", "Sugar", "Lemon juice", "Lamb or chicken"],
      "recipe": "Reduce pomegranate juice with sugar and lemon juice until syrupy. Use as a glaze for grilled lamb or chicken in the last few minutes of cooking.",
      "cookingTime": "20 minutes",
      "difficulty": "Medium",
      "servings": "Makes 1/2 cup glaze",
      "tips": "Watch carefully to prevent burning. The glaze should coat the back of a spoon when ready."
    },
    "Potato": {
      "name": "Garlic Herb Roasted Potatoes",
      "category": "Vegetable",
      "nutrition": "Good source of potassium, vitamin C, and complex carbohydrates.",
      "ingredients": ["Potatoes", "Garlic", "Rosemary", "Thyme", "Olive oil", "Salt"],
      "recipe": "Cut potatoes into wedges, toss with minced garlic, herbs, olive oil, and salt. Roast at 425°F for 30-35 minutes until golden and crispy.",
      "cookingTime": "40 minutes",
      "difficulty": "Easy",
      "servings": "4-6",
      "tips": "Par-boil potatoes for 5 minutes before roasting for extra fluffiness inside."
    },
    "Raddish": {
      "name": "Pickled Radish Salad",
      "category": "Vegetable",
      "nutrition": "Low in calories, good source of vitamin C and fiber.",
      "ingredients": ["Radishes", "Rice vinegar", "Sugar", "Salt", "Sesame oil", "Scallions"],
      "recipe": "Thinly slice radishes, salt for 15 minutes, then rinse. Toss with rice vinegar, sugar, sesame oil, and chopped scallions. Chill for 1 hour.",
      "cookingTime": "20 minutes + chilling",
      "difficulty": "Easy",
      "servings": "3-4",
      "tips": "Use a mandoline for paper-thin slices. Great as a side dish with Asian meals."
    },
    "Soy beans": {
      "name": "Edamame Hummus",
      "category": "Legume",
      "nutrition": "Complete protein, high in fiber, folate, and isoflavones.",
      "ingredients": ["Shelled edamame", "Tahini", "Lemon juice", "Garlic", "Olive oil", "Salt"],
      "recipe": "Steam edamame for 5 minutes, then blend with tahini, lemon juice, garlic, olive oil, and salt until smooth. Serve with vegetables or pita chips.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy",
      "servings": "4-6",
      "tips": "Frozen edamame works perfectly. Add water gradually to achieve desired consistency."
    },
    "Spinach": {
      "name": "Creamed Spinach",
      "category": "Vegetable",
      "nutrition": "Extremely high in iron, vitamin K, and folate. Rich in antioxidants.",
      "ingredients": ["Fresh spinach", "Cream", "Garlic", "Nutmeg", "Parmesan cheese", "Butter"],
      "recipe": "Sauté garlic in butter, add spinach until wilted. Add cream and nutmeg, simmer until thickened. Stir in Parmesan cheese before serving.",
      "cookingTime": "15 minutes",
      "difficulty": "Easy",
      "servings": "3-4",
      "tips": "Squeeze excess water from cooked spinach. Fresh spinach works best, but frozen can be used."
    },
    "Sweetcorn": {
      "name": "Corn Chowder",
      "category": "Grain",
      "nutrition": "Good source of fiber, thiamine, and folate. Provides sustained energy.",
      "ingredients": ["Sweet corn", "Potatoes", "Onions", "Cream", "Vegetable broth", "Herbs"],
      "recipe": "Sauté onions, add diced potatoes and corn kernels. Add broth, simmer until potatoes are tender. Stir in cream and herbs, season to taste.",
      "cookingTime": "30 minutes",
      "difficulty": "Medium",
      "servings": "4-6",
      "tips": "Use corn cobs to make the broth more flavorful. Blend half the soup for better texture."
    },
    "Sweet potato": {
      "name": "Cinnamon Roasted Sweet Potatoes",
      "category": "Vegetable",
      "nutrition": "High in beta-carotene, fiber, and potassium. Lower glycemic index than regular potatoes.",
      "ingredients": ["Sweet potatoes", "Cinnamon", "Maple syrup", "Olive oil", "Salt", "Pecans"],
      "recipe": "Cube sweet potatoes, toss with olive oil, cinnamon, maple syrup, and salt. Roast at 400°F for 25 minutes. Top with chopped pecans.",
      "cookingTime": "30 minutes",
      "difficulty": "Easy",
      "servings": "4-6",
      "tips": "Don't overcrowd the pan for better caramelization. Great as a side dish or salad topper."
    },
    "Tomato": {
      "name": "Caprese Salad",
      "category": "Fruit",
      "nutrition": "Rich in lycopene, vitamin C, and potassium. Lycopene is better absorbed when cooked.",
      "ingredients": ["Ripe tomatoes", "Fresh mozzarella", "Fresh basil", "Balsamic glaze", "Olive oil", "Salt"],
      "recipe": "Slice tomatoes and mozzarella. Arrange alternating with basil leaves. Drizzle with olive oil and balsamic glaze, season with salt and pepper.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "2-4",
      "tips": "Use the ripest tomatoes possible. Let salad sit at room temperature for 15 minutes before serving."
    },
    "Turnip": {
      "name": "Honey Glazed Turnips",
      "category": "Vegetable",
      "nutrition": "Good source of vitamin C, fiber, and potassium. Lower in calories than potatoes.",
      "ingredients": ["Young turnips", "Honey", "Butter", "Fresh thyme", "Salt", "Pepper"],
      "recipe": "Peel and quarter turnips. Sauté in butter until tender, about 15 minutes. Add honey and thyme, cook until glazed. Season with salt and pepper.",
      "cookingTime": "20 minutes",
      "difficulty": "Easy",
      "servings": "3-4",
      "tips": "Choose smaller, younger turnips for milder flavor. Great alternative to roasted root vegetables."
    },
    "Watermelon": {
      "name": "Watermelon Feta Salad",
      "category": "Fruit",
      "nutrition": "High water content, contains lycopene and vitamin C. Very low in calories.",
      "ingredients": ["Watermelon", "Feta cheese", "Mint leaves", "Lime juice", "Black pepper", "Olive oil"],
      "recipe": "Cube watermelon and arrange with crumbled feta and torn mint leaves. Drizzle with lime juice and olive oil, finish with black pepper.",
      "cookingTime": "10 minutes",
      "difficulty": "Easy",
      "servings": "4-6",
      "tips": "Chill ingredients beforehand. The sweet-salty combination is perfect for summer."
    }
  };

  static Map<String, dynamic>? getFoodInfo(String foodName) {
    return foods[foodName];
  }

  static List<String> getAllFoodNames() {
    return foods.keys.toList();
  }

  static List<String> getFoodsByCategory(String category) {
    return foods.entries
        .where((entry) => entry.value['category'] == category)
        .map((entry) => entry.key)
        .toList();
  }
} 