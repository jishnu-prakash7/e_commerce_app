import 'dart:convert';

List<ProductListModel> productListModelFromJson(String str) =>
    List<ProductListModel>.from(
        json.decode(str).map((x) => ProductListModel.fromJson(x)));

String productListModelToJson(List<ProductListModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ProductListModel {
  int id;
  String title;
  String slug;
  num price;
  String description;
  ProductCategory category;
  List<String> images;
  DateTime creationAt;
  DateTime updatedAt;
  int quantity;

  ProductListModel({
    required this.id,
    required this.title,
    required this.slug,
    required this.price,
    required this.description,
    required this.category,
    required this.images,
    required this.creationAt,
    required this.updatedAt,
    required this.quantity,
  });

  factory ProductListModel.fromJson(Map<String, dynamic> json) =>
      ProductListModel(
          id: json["id"] ?? 0, 
          title: json["title"] ?? '',
          slug: json["slug"] ?? '',
          price: json["price"] ?? 0,
          description: json["description"] ?? '',
          category: ProductCategory.fromJson(json["category"] ?? {}),
          images: List<String>.from((json["images"] ?? []).map((x) => x)),
          creationAt:
              DateTime.parse(json["creationAt"] ?? DateTime.now().toString()),
          updatedAt:
              DateTime.parse(json["updatedAt"] ?? DateTime.now().toString()),
          quantity: json["quantity"] ?? 1);

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "slug": slug,
        "price": price,
        "description": description,
        "category": category.toJson(),
        "images": List<dynamic>.from(images.map((x) => x)),
        "creationAt": creationAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "quantity": quantity,
      };
}

class ProductCategory {
  int id;
  String name;
  String slug;
  String image;
  DateTime creationAt;
  DateTime updatedAt;

  ProductCategory({
    required this.id,
    required this.name,
    required this.slug,
    required this.image,
    required this.creationAt,
    required this.updatedAt,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      ProductCategory(
        id: json["id"] ?? 0,
        name: json["name"] ?? '',
        slug: json["slug"] ?? '',
        image: json["image"] ?? '',
        creationAt:
            DateTime.parse(json["creationAt"] ?? DateTime.now().toString()),
        updatedAt:
            DateTime.parse(json["updatedAt"] ?? DateTime.now().toString()),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "slug": slug,
        "image": image,
        "creationAt": creationAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
      };
}
