import "package:flutter_baigiuaky_nhom5/model/product.dart";

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartStore {
  static final CartStore _instance = CartStore._internal();
  factory CartStore() => _instance;
  CartStore._internal();

  final List<CartItem> items = [];

  void addToCart(Product p) {
    try {
      CartItem item =
          items.firstWhere((e) => e.product.id == p.id);
      item.quantity++;
    } catch (e) {
      items.add(CartItem(product: p));
    }
  }

  void removeFromCart(int productId) {
    items.removeWhere((item) => item.product.id == productId);
  }

  void increaseQty(int productId) {
    var item =
        items.firstWhere((e) => e.product.id == productId);
    item.quantity++;
  }

  void decreaseQty(int productId) {
    var item =
        items.firstWhere((e) => e.product.id == productId);
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      items.remove(item);
    }
  }

  void clearCart() {
    items.clear();
  }

  double getTotalPrice() {
    double total = 0;
    for (var item in items) {
      total += item.product.price * item.quantity;
    }
    return total;
  }

  int get totalQuantity {
    int count = 0;
    for (var item in items) {
      count += item.quantity;
    }
    return count;
  }
}
