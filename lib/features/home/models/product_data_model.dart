// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ProductDataModel {
  final int id;
  final String name;
  final String category;
  final double price;
  final String unit;
  final String image;
  final String description;
  final bool inStock;

  ProductDataModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.unit,
    required this.image,
    required this.description,
    required this.inStock,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'unit': unit,
      'image': image,
      'description': description,
      'inStock': inStock,
    };
  }

  factory ProductDataModel.fromMap(Map<String, dynamic> map) {
    return ProductDataModel(
      id: map['id'] as int,
      name: map['name'] as String,
      category: map['category'] as String,
      price: map['price'] as double,
      unit: map['unit'] as String,
      image: map['image'] as String,
      description: map['description'] as String,
      inStock: map['inStock'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory ProductDataModel.fromJson(String source) =>
      ProductDataModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
