class Recipe {
  final String id;
  final String title;
  final String category;
  final String area;
  final String instructions;
  final String thumbnail;
  String personalNote;

  Recipe({
    required this.id,
    required this.title,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumbnail,
    this.personalNote = '',
  });

  factory Recipe.fromApiJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['idMeal']?.toString() ?? '',
      title: json['strMeal']?.toString() ?? 'Tanpa Judul',
      category: json['strCategory']?.toString() ?? 'Umum',
      area: json['strArea']?.toString() ?? 'Internasional',
      instructions: json['strInstructions']?.toString() ?? 'Tidak ada instruksi.',
      thumbnail: json['strMealThumb']?.toString() ?? '',
    );
  }

  factory Recipe.fromStorageJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      area: json['area']?.toString() ?? '',
      instructions: json['instructions']?.toString() ?? '',
      thumbnail: json['thumbnail']?.toString() ?? '',
      personalNote: json['personalNote']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'area': area,
      'instructions': instructions,
      'thumbnail': thumbnail,
      'personalNote': personalNote,
    };
  }
}