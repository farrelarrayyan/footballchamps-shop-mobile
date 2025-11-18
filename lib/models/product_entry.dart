// To parse this JSON data, do
//
//     final productEntry = productEntryFromJson(jsonString);

import 'dart:convert';

ProductEntry productEntryFromJson(String str) => ProductEntry.fromJson(json.decode(str));

String productEntryToJson(ProductEntry data) => json.encode(data.toJson());

class ProductEntry {
    String id;
    String name;
    String brand;
    int price;
    int stock;
    String description;
    String thumbnail;
    String category;
    bool isPopular;
    int userId;
    String username;
    int productSold;

    ProductEntry({
        required this.id,
        required this.name,
        required this.brand,
        required this.price,
        required this.stock,
        required this.description,
        required this.thumbnail,
        required this.category,
        required this.isPopular,
        required this.userId,
        required this.username,
        required this.productSold,
    });

    factory ProductEntry.fromJson(Map<String, dynamic> json) => ProductEntry(
        id: json["id"],
        name: json["name"],
        brand: json["brand"],
        price: json["price"],
        stock: json["stock"],
        description: json["description"],
        thumbnail: json["thumbnail"],
        category: json["category"],
        isPopular: json["is_popular"],
        userId: json["user_id"],
        username: json["username"],
        productSold: json["product_sold"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "brand": brand,
        "price": price,
        "stock": stock,
        "description": description,
        "thumbnail": thumbnail,
        "category": category,
        "is_popular": isPopular,
        "user_id": userId,
        "username": username,
        "product_sold": productSold,
    };
}
