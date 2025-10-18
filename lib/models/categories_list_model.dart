import 'dart:convert';

List<CategoriesListModel> categoriesListModelFromJson(String str) =>
    List<CategoriesListModel>.from(
        json.decode(str).map((x) => CategoriesListModel.fromJson(x)));

String categoriesListModelToJson(List<CategoriesListModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CategoriesListModel {
  int id;
  String name;
  String slug;
  String image;
  DateTime creationAt;
  DateTime updatedAt;

  CategoriesListModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.image,
    required this.creationAt,
    required this.updatedAt,
  });

  factory CategoriesListModel.fromJson(Map<String, dynamic> json) =>
      CategoriesListModel(
        id: json["id"] ?? 0,
        name: json["name"] ?? '',
        slug: json["slug"] ?? '',
        image: json["image"] ?? '',
        creationAt:
            DateTime.parse(json["creationAt"] ?? DateTime.now().toString()),
        updatedAt:
            DateTime.parse(json["updatedAt"] ?? DateTime.now().toString() ),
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
