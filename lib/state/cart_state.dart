import 'package:flutter/material.dart';
import '../models/product.dart';

class CartItem {
  final Product product;
  int quantity;
  String size;
  String color;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.size = 'M',
    this.color = 'Soft Mauve',
  });
}

class CartState extends ChangeNotifier {
  static final CartState _instance = CartState._internal();
  factory CartState() => _instance;
  CartState._internal() {
    // Seed with 3 default items matching the cart/checkout Figma designs!
    // 1. Silk Blend Knit Sweater (or Serene Drape Coat) - $185
    // 2. Pleated Wool Trousers - $240
    // 3. Minimalist Leather Sneakers - $195
    final Product knitSweater = Product(
      id: 'knit_sweater',
      name: 'Silk Blend Knit Sweater',
      price: 185.0,
      category: 'Knitwear',
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuA4lCCBjxcZWTc8VgnQHhOEEGhxFSnRK9c1OkwfEMahToKJHd2YLo59Xtqfkqyt9ySgZYIc_EZK59CTERZfIH0ZWPsUCd3FgQmWRqBzwCtd5r9YqSdFqKdEZ1pia8Os8ZpJdM61-Fae1bRBHFTxAMTKRQo1n2ZS_5KsdqLPQbjkhWAnyr9GuxLWQElv6hqp3qgnxWZ8qlKyqkFTECegGOTIeknFlIK98pYJMliyC93q98l06t4yXP3qVUEFt59sVoVq9I6Brq5oI1M',
      description: 'Cozy silk blend pullover.',
      colorName: 'Mauve',
      sizes: ['S', 'M', 'L'],
      colorHexes: ['#E2BCCF'],
    );

    final Product pleatedTrousers = Product(
      id: 'pleated_wool_trousers_cart',
      name: 'Pleated Wool Trousers',
      price: 240.0,
      category: 'Bottoms',
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCP95eV3hAKxNiUQKf46R-YH160ie0znJyL9S2YT9rUdUwt_NMSzumLOtgLu_PksgazEX9dUOunbokSyJKGcfk4lqyiicuDxSUJyS8HPL5a1sXRAASg0FfTOqSL7ZNUHIqXNNAfzDcXLTCjKUQ8PErFJSXUe8RdZBH1csdRRJfsV6IgQ_DwEbtEfUwSRQUzdErDB1ShfeW6_f7e4JRpBsfdzrfgfCoHjX6fAy1ApKPMy8r4WLWjVDIYtBti-U7JCUyW9OMYHIEyY2w',
      description: 'Plum tailored trousers.',
      colorName: 'Deep Plum',
      sizes: ['32', '34'],
      colorHexes: ['#3F3D56'],
    );

    final Product leatherSneakers = Product(
      id: 'minimalist_sneakers',
      name: 'Minimalist Leather Sneakers',
      price: 195.0,
      category: 'Footwear',
      imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBwW5Xx0fIlOv_UOGoxsA5on1mUJOej36T5DkphVR70si-YmFwlBqMFzkWfmV1ZnA_72a8GwlMszcmI08eNDXQCjXzu2n2z0vYMRTSrQ1JJc55Qd4ptbrA4K8GaPU3o5bZmLg14350CRQHaimmPfHTXLpEay89Q7vDWUG39f9AUyvbrQIoxFjwUXszmGGpHyke9k0iM-dp9UqelVS-j7j6yM9gFmKrYy2gH1QzrFt8WcR8TCuWHwgRn39lbEVNEIZmoelDjQWKxGKk',
      description: 'Bone leather minimal shoe.',
      colorName: 'Bone',
      sizes: ['41', '42', '43'],
      colorHexes: ['#DADADA'],
    );

    _items = [
      CartItem(product: knitSweater, size: 'Medium', color: 'Mauve'),
      CartItem(product: pleatedTrousers, size: '32', color: 'Deep Plum'),
      CartItem(product: leatherSneakers, size: '42', color: 'Bone'),
    ];
  }

  List<CartItem> _items = [];
  List<CartItem> get items => _items;

  int get totalItemsCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.fold(0.0, (sum, item) => sum + (item.product.price * item.quantity));
  
  double get tax => subtotal * 0.08; // 8% Tax

  double _shippingCost = 0.0; // Free by default
  double get shippingCost => _shippingCost;

  void setExpressShipping(bool isExpress) {
    _shippingCost = isExpress ? 25.0 : 0.0;
    notifyListeners();
  }

  double get total => subtotal + tax + _shippingCost;

  void addProduct(Product product, {String size = 'M', String color = 'Soft Mauve'}) {
    final existingIndex = _items.indexWhere(
      (item) => item.product.id == product.id && item.size == size && item.color == color
    );
    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(product: product, size: size, color: color));
    }
    notifyListeners();
  }

  void incrementQuantity(CartItem item) {
    item.quantity++;
    notifyListeners();
  }

  void decrementQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(item);
    }
    notifyListeners();
  }

  void removeItem(CartItem item) {
    _items.remove(item);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
