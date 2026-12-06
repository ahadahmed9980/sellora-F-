import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sellora/models/cartModel.dart';
import 'package:sellora/models/product_sale_listModel.dart';
import 'package:sellora/models/setupCategoryModel.dart';

class Newsalecontroller extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final RxInt selectedIndex = 0.obs;
  RxInt quantity = 0.obs;

  // product  list controller
  final RxList<CategoryItemCount> setupCategories = <CategoryItemCount>[
    CategoryItemCount(title: "All", count: 1),
    CategoryItemCount(title: "Beverages", count: 1),
    CategoryItemCount(title: "Snacks", count: 1),
    CategoryItemCount(title: "Grocery", count: 1),
    CategoryItemCount(title: "Others", count: 1),
  ].obs;

  // cart items
  final RxList<CartItem> cartItems = <CartItem>[].obs;

  var products = <SaleProductItem>[
    SaleProductItem(
      id: '1',
      sku: 'BEV-001',
      name: 'Coca Cola 1.5L',
      category: 'Beverages',
      price: 220,
      stockCount: 24,
      imageUrl: 'assets/images/coke.png',
    ),
    SaleProductItem(
      id: '2',
      sku: 'SNK-001',
      name: 'Lays Classic Salted...',
      category: 'Snacks',
      price: 110,
      stockCount: 18,
      imageUrl: 'assets/images/lays.png',
    ),
    SaleProductItem(
      id: '3',
      sku: 'DRY-001',
      name: "Olper's Milk 1L",
      category: 'Dairy',
      price: 290,
      stockCount: 3,
      imageUrl: 'assets/images/olpers.png',
    ),
    SaleProductItem(
      id: '4',
      sku: 'BKR-001',
      name: 'Dawn White Bread Lg',
      category: 'Bakery',
      price: 180,
      stockCount: 0,
      imageUrl: 'assets/images/bread.png',
    ),
    SaleProductItem(
      id: '5',
      sku: 'GRC-001',
      name: 'National Tomato Ketchup',
      category: 'Grocery',
      price: 250,
      stockCount: 45,
      imageUrl: 'assets/images/ketchup.png',
    ),
    SaleProductItem(
      id: '6',
      sku: 'BEV-002',
      name: 'Nestle Pure Life 1.5L',
      category: 'Beverages',
      price: 90,
      stockCount: 32,
      imageUrl: 'assets/images/water.png',
    ),
  ].obs;

  // get quantity sku from cart items
  int getQuantityBySku(String sku) {
    final index = cartItems.indexWhere((item) => item.sku == sku);
    if (index == -1) {
      return 0;
    } else {
      return cartItems[index].quantity;
    }
  }

  // add to cart section
  void addtoCart(SaleProductItem product) {
    final existingIndex = cartItems.indexWhere(
      (item) => item.sku == product.sku,
    );
    if (existingIndex != -1) {
      final item = cartItems[existingIndex];
      item.updateQuantity(item.quantity + 1);
      cartItems.refresh();
    } else {
      cartItems.add(
        CartItem(
          sku: product.sku,
          name: product.name,
          pricePerUnit: product.price,
        ),
      );
    }
  }

  void decreaseQuantity(SaleProductItem product) {
    final existingIndex = cartItems.indexWhere(
      (item) => item.sku == product.sku,
    );
    if (existingIndex == -1) return;
    final item = cartItems[existingIndex];
    if (item.quantity > 1) {
      item.updateQuantity(item.quantity - 1);
      cartItems.refresh();
    } else {
      cartItems.removeAt(existingIndex);
    }
  }
}
// bottom modewl

class CartBottomSheet extends StatelessWidget {
  const CartBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      child: const Center(
        child: Text(
          "Cart Summary",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}