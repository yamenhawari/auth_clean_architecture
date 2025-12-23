import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String name;
  final String description;
  final double price;
  final int stockQuantity;
  final String category;
  final List<String> images;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stockQuantity,
    required this.category,
    required this.images,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    price,
    stockQuantity,
    category,
    images,
  ];
}
