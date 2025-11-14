import 'package:nowa_runtime/nowa_runtime.dart';

@NowaGenerated()
class ShopProject {
  ShopProject({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.programmerName,
    required this.price,
    required this.imageUrl,
  });

  factory ShopProject.fromJson(Map<String, dynamic> json) {
    return ShopProject(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      programmerName: json['programmerName'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String,
    );
  }

  final String id;

  final String title;

  final String description;

  final String category;

  final String programmerName;

  final double price;

  final String imageUrl;

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'programmerName': programmerName,
      'price': price,
      'imageUrl': imageUrl,
    };
  }
}
