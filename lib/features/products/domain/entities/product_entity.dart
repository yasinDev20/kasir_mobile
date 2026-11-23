// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String? id;
  final String?  imagePath;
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

  ProductEntity copyWith({
    String? id,
    String? imagePath,
    String? name,
    int? price,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProductEntity(
      id: id ?? this.id,
      imagePath: imagePath ?? this.imagePath,
      name: name ?? this.name,
      price: price ?? this.price,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
