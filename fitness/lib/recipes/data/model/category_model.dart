class CategoryResponse {
  final List<CategoryModel> categories;

  const CategoryResponse({required this.categories});

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      categories: List<CategoryModel>.from(
        json['categories'].map((x) => CategoryModel.fromJson(x)),
      ),
    );
  }
}

class CategoryModel {
  final String id;
  final String name;
  final String thumbUrl;
  final String description;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.thumbUrl,
    required this.description,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['idCategory'] as String? ?? '',
      name: json['strCategory'] as String? ?? '',
      thumbUrl: json['strCategoryThumb'] as String? ?? '',
      description: json['strCategoryDescription'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'idCategory': id,
      'strCategory': name,
      'strCategoryThumb': thumbUrl,
      'strCategoryDescription': description,
    };
  }
}
