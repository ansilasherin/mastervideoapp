// To parse this JSON data, do
//
//     final catlistModel = catlistModelFromJson(jsonString);

import 'dart:convert';

CatlistModel catlistModelFromJson(String str) => CatlistModel.fromJson(json.decode(str));

String catlistModelToJson(CatlistModel data) => json.encode(data.toJson());

class CatlistModel {
    List<Category> categories;
    bool status;

    CatlistModel({
        required this.categories,
        required this.status,
    });

    factory CatlistModel.fromJson(Map<String, dynamic> json) => CatlistModel(
        categories: List<Category>.from(json["categories"].map((x) => Category.fromJson(x))),
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
        "status": status,
    };
}

class Category {
    int id;
    String title;
    String image;

    Category({
        required this.id,
        required this.title,
        required this.image,
    });

    factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json["id"],
        title: json["title"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "image": image,
    };
}
