import 'package:flutter/foundation.dart';
import '../models/product.dart';

class CartItem {
  final Product product;
  int qty;
  CartItem(this.product, this.qty);
}

class CartController extends ChangeNotifier {
  CartController._();
  static final CartController instance = CartController._();

  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  int get count => _items.values.fold(0, (sum, i) => sum + i.qty);

  double get subtotal =>
      _items.values.fold(0.0, (sum, i) => sum + i.product.price * i.qty);

  double get delivery => (subtotal == 0 || subtotal >= 499) ? 0 : 40;

  double get total => subtotal + delivery;

  int qtyOf(String id) => _items[id]?.qty ?? 0;

  void add(Product p) {
    final existing = _items[p.id];
    if (existing == null) {
      _items[p.id] = CartItem(p, 1);
    } else {
      existing.qty++;
    }
    notifyListeners();
  }

  void remove(Product p) {
    final existing = _items[p.id];
    if (existing == null) return;
    if (existing.qty <= 1) {
      _items.remove(p.id);
    } else {
      existing.qty--;
    }
    notifyListeners();
  }

  void delete(Product p) {
    _items.remove(p.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}