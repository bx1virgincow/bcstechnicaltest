import 'package:technical_test/feature/dashboard/data/model/product_model.dart';

class ProductEntity {
  int id;
  String title;
  String description;
  String category;
  double price;
  double rating;
  String thumbnail;

  ProductEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.thumbnail,
  });

  factory ProductEntity.fromJson(ProductModel model) => ProductEntity(
    id: model.id,
    title: model.title,
    description: model.description,
    category: model.category,
    price: model.price,
    rating: model.rating,
    thumbnail: model.thumbnail,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "category": category,
    "price": price,
    "rating": rating,
    "thumbnail": thumbnail,
  };
}
