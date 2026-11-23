// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';

import 'package:kasir_mobile/features/products/domain/entities/product_entity.dart';

class ProductModel extends Equatable {
  final String id;
  final String imagePath;
  final String name;
  final int price;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  const new({
    required this.id,
    required this.imagePath,
    required this.name,
    required this.price,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props {
    return [id, imagePath, name, price, notes, createdAt, updatedAt];
  }

  ProductEntity toEntity() {
    return ProductEntity(
      id: id,
      imagePath: imagePath,
      name: name,
      price: price,
      notes: notes,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory ProductModel.fromEntity(
    ProductEntity entity, {
    required String id,
    required String imagePath,
  }) {
    return ProductModel(
      id: id,
      imagePath: imagePath,
      name: entity.name,
      price: entity.price,
      notes: entity.notes,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'image_path': imagePath,
      'name': name,
      'price': price,
      'notes': notes,
      'created_at': createdAt.toUtc().toIso8601String(),
      'updated_at': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as String,
      imagePath: map['image_path'] as String,
      name: map['name'] as String,
      price: map['price'] as int,
      notes: map['notes'] as String,
      createdAt: DateTime.parse(map['created_at'] as String).toLocal(),
      updatedAt: DateTime.parse(map['updated_at'] as String).toLocal(),
    );
  }

  String toJson() => json.encode(toMap());

  factory ProductModel.fromJson(String source) =>
      ProductModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
