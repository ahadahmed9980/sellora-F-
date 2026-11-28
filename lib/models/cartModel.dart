class CartItem {
  final String sku;
  final String name;
  final double pricePerUnit;
  int quantity;
  double totalPrice;

  CartItem({
    required this.sku,
    required this.name,
    required this.pricePerUnit,
    this.quantity = 1,
  }) : totalPrice = pricePerUnit * quantity;

  // Quantity update karne par totalPrice khud recalculate hogi
  void updateQuantity(int newQty) {
    quantity = newQty;
    totalPrice = pricePerUnit * quantity;
  }

  // Agar map format mein dekhna ya use karna ho
  Map<String, dynamic> toMap() {
    return {
      'sku': sku,
      'name': name,
      'price_per_unit': pricePerUnit,
      'quantity': quantity,
      'total_price': totalPrice,
    };
  }
}