class CategoryModel {
  final String id;
  final String name;
  final List<SubCategory> subcategories;

  CategoryModel({
    required this.id,
    required this.name,
    required this.subcategories,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],

      subcategories: (json['subcategories'] as List)
          .map((e) => SubCategory.fromJson(e))
          .toList(),
    );
  }
}

class SubCategory {
  final String id;
  final String name;
  final String frequencyType;

  SubCategory({
    required this.id,
    required this.name,
    required this.frequencyType,
  });

  factory SubCategory.fromJson(Map<String, dynamic> json) {
    return SubCategory(
      id: json['id'],
      name: json['name'],
      frequencyType: json['frequencyType'],
    );
  }
}