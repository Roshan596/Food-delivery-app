class Meal {
  final String id;
  final String name;
  final String image;
  final String category;
  final String area;
  final int price;

  Meal({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.area,
    required this.price,
  });

  /// 🔥 JSON → MODEL
  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'] ?? "",
      name: json['strMeal'] ?? "",
      image: json['strMealThumb'] ?? "",
      category: json['strCategory'] ?? "",
      area: json['strArea'] ?? "",
      price: 100, // dummy (later dynamic kar sakte)
    );
  }

  /// 🔥 MODEL → JSON (future use)
  Map<String, dynamic> toJson() {
    return {
      'idMeal': id,
      'strMeal': name,
      'strMealThumb': image,
      'strCategory': category,
      'strArea': area,
      'price': price,
    };
  }
}