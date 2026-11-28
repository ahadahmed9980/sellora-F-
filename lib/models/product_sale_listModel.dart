import 'package:flutter/widgets.dart';

class SaleProductItem {
  final String id;
  final String sku;
  final String name;
  final String category;
  final double price;
  final int stockCount;
  final String imageUrl;

  SaleProductItem({
    required this.id,
    required this.sku,
    required this.name,
    required this.category,
    required this.price,
    required this.stockCount,
    required this.imageUrl,

  });

  bool get isOutOfStock => stockCount <= 0;
  bool get isLowStock => stockCount > 0 && stockCount <= 5;
}

class SaleCategoryItem {
  final String title;
  final IconData? icon;

  SaleCategoryItem({
    required this.title,
    this.icon,
  });
}