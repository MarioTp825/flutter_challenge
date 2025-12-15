class RecipeDetailModel {
  final String id;
  final String name;
  final String? alternateName;
  final String? category;
  final String? area;
  final String? instructions;
  final String? thumbUrl;
  final String? tags;
  final String? youtube;

  // Ingredients
  final String? ingredient1;
  final String? ingredient2;
  final String? ingredient3;
  final String? ingredient4;
  final String? ingredient5;
  final String? ingredient6;
  final String? ingredient7;
  final String? ingredient8;
  final String? ingredient9;
  final String? ingredient10;
  final String? ingredient11;
  final String? ingredient12;
  final String? ingredient13;
  final String? ingredient14;
  final String? ingredient15;
  final String? ingredient16;
  final String? ingredient17;
  final String? ingredient18;
  final String? strIngredient19;
  final String? strIngredient20;

  // Measures
  final String? strMeasure1;
  final String? strMeasure2;
  final String? strMeasure3;
  final String? strMeasure4;
  final String? strMeasure5;
  final String? strMeasure6;
  final String? strMeasure7;
  final String? strMeasure8;
  final String? strMeasure9;
  final String? strMeasure10;
  final String? strMeasure11;
  final String? strMeasure12;
  final String? strMeasure13;
  final String? strMeasure14;
  final String? strMeasure15;
  final String? strMeasure16;
  final String? strMeasure17;
  final String? strMeasure18;
  final String? strMeasure19;
  final String? strMeasure20;

  final String? strSource;
  final String? strImageSource;
  final String? strCreativeCommonsConfirmed;
  final String? dateModified;

  RecipeDetailModel({
    required this.id,
    required this.name,
    this.alternateName,
    this.category,
    this.area,
    this.instructions,
    this.thumbUrl,
    this.tags,
    this.youtube,
    this.ingredient1,
    this.ingredient2,
    this.ingredient3,
    this.ingredient4,
    this.ingredient5,
    this.ingredient6,
    this.ingredient7,
    this.ingredient8,
    this.ingredient9,
    this.ingredient10,
    this.ingredient11,
    this.ingredient12,
    this.ingredient13,
    this.ingredient14,
    this.ingredient15,
    this.ingredient16,
    this.ingredient17,
    this.ingredient18,
    this.strIngredient19,
    this.strIngredient20,
    this.strMeasure1,
    this.strMeasure2,
    this.strMeasure3,
    this.strMeasure4,
    this.strMeasure5,
    this.strMeasure6,
    this.strMeasure7,
    this.strMeasure8,
    this.strMeasure9,
    this.strMeasure10,
    this.strMeasure11,
    this.strMeasure12,
    this.strMeasure13,
    this.strMeasure14,
    this.strMeasure15,
    this.strMeasure16,
    this.strMeasure17,
    this.strMeasure18,
    this.strMeasure19,
    this.strMeasure20,
    this.strSource,
    this.strImageSource,
    this.strCreativeCommonsConfirmed,
    this.dateModified,
  });

  factory RecipeDetailModel.fromJson(Map<String, dynamic> json) {
    return RecipeDetailModel(
      id: json['idMeal'],
      name: json['strMeal'],
      alternateName: json['strMealAlternate'],
      category: json['strCategory'],
      area: json['strArea'],
      instructions: json['strInstructions'],
      thumbUrl: json['strMealThumb'],
      tags: json['strTags'],
      youtube: json['strYoutube'],
      ingredient1: json['strIngredient1'],
      ingredient2: json['strIngredient2'],
      ingredient3: json['strIngredient3'],
      ingredient4: json['strIngredient4'],
      ingredient5: json['strIngredient5'],
      ingredient6: json['strIngredient6'],
      ingredient7: json['strIngredient7'],
      ingredient8: json['strIngredient8'],
      ingredient9: json['strIngredient9'],
      ingredient10: json['strIngredient10'],
      ingredient11: json['strIngredient11'],
      ingredient12: json['strIngredient12'],
      ingredient13: json['strIngredient13'],
      ingredient14: json['strIngredient14'],
      ingredient15: json['strIngredient15'],
      ingredient16: json['strIngredient16'],
      ingredient17: json['strIngredient17'],
      ingredient18: json['strIngredient18'],
      strIngredient19: json['strIngredient19'],
      strIngredient20: json['strIngredient20'],
      strMeasure1: json['strMeasure1'],
      strMeasure2: json['strMeasure2'],
      strMeasure3: json['strMeasure3'],
      strMeasure4: json['strMeasure4'],
      strMeasure5: json['strMeasure5'],
      strMeasure6: json['strMeasure6'],
      strMeasure7: json['strMeasure7'],
      strMeasure8: json['strMeasure8'],
      strMeasure9: json['strMeasure9'],
      strMeasure10: json['strMeasure10'],
      strMeasure11: json['strMeasure11'],
      strMeasure12: json['strMeasure12'],
      strMeasure13: json['strMeasure13'],
      strMeasure14: json['strMeasure14'],
      strMeasure15: json['strMeasure15'],
      strMeasure16: json['strMeasure16'],
      strMeasure17: json['strMeasure17'],
      strMeasure18: json['strMeasure18'],
      strMeasure19: json['strMeasure19'],
      strMeasure20: json['strMeasure20'],
      strSource: json['strSource'],
      strImageSource: json['strImageSource'],
      strCreativeCommonsConfirmed: json['strCreativeCommonsConfirmed'],
      dateModified: json['dateModified'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealAlternate': alternateName,
      'strCategory': category,
      'strArea': area,
      'strInstructions': instructions,
      'strMealThumb': thumbUrl,
      'strTags': tags,
      'strYoutube': youtube,
      'strIngredient1': ingredient1,
      'strIngredient2': ingredient2,
      'strIngredient3': ingredient3,
      'strIngredient4': ingredient4,
      'strIngredient5': ingredient5,
      'strIngredient6': ingredient6,
      'strIngredient7': ingredient7,
      'strIngredient8': ingredient8,
      'strIngredient9': ingredient9,
      'strIngredient10': ingredient10,
      'strIngredient11': ingredient11,
      'strIngredient12': ingredient12,
      'strIngredient13': ingredient13,
      'strIngredient14': ingredient14,
      'strIngredient15': ingredient15,
      'strIngredient16': ingredient16,
      'strIngredient17': ingredient17,
      'strIngredient18': ingredient18,
      'strIngredient19': strIngredient19,
      'strIngredient20': strIngredient20,
      'strMeasure1': strMeasure1,
      'strMeasure2': strMeasure2,
      'strMeasure3': strMeasure3,
      'strMeasure4': strMeasure4,
      'strMeasure5': strMeasure5,
      'strMeasure6': strMeasure6,
      'strMeasure7': strMeasure7,
      'strMeasure8': strMeasure8,
      'strMeasure9': strMeasure9,
      'strMeasure10': strMeasure10,
      'strMeasure11': strMeasure11,
      'strMeasure12': strMeasure12,
      'strMeasure13': strMeasure13,
      'strMeasure14': strMeasure14,
      'strMeasure15': strMeasure15,
      'strMeasure16': strMeasure16,
      'strMeasure17': strMeasure17,
      'strMeasure18': strMeasure18,
      'strMeasure19': strMeasure19,
      'strMeasure20': strMeasure20,
      'strSource': strSource,
      'strImageSource': strImageSource,
      'strCreativeCommonsConfirmed': strCreativeCommonsConfirmed,
      'dateModified': dateModified,
    };
  }
}
