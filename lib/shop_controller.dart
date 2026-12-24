import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

enum ProductArtType { shoe, headphones, watch, tote }

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.variant,
    required this.bg,
    required this.art,
    required this.rating,
    required this.reviews,
    required this.description,
    required this.sizes,
    required this.colors,
  });

  final String id;
  final String name;
  final String category;
  final double price;
  final String variant;
  final Color bg;
  final ProductArtType art;
  final double rating;
  final int reviews;
  final String description;
  final List<int> sizes;
  final List<Color> colors;
}

class CartItem {
  CartItem({required this.product, required this.variant, this.qty = 1});

  final Product product;
  final String variant;
  int qty;
}

class ShopController extends GetxController {
  final tabIndex = 0.obs;
  final selectedCategory = 'All'.obs;
  final searchQuery = ''.obs;

  final categories = const ['All', 'Shoes', 'Audio', 'Watches', 'Bags'];

  final products = const <Product>[
    Product(
      id: '1',
      name: 'Air Runner',
      category: 'Shoes',
      price: 89,
      variant: 'Size 41 · Coral',
      bg: Color(0xFFFDECE7),
      art: ProductArtType.shoe,
      rating: 4.8,
      reviews: 230,
      description: 'Lightweight running shoe with breathable mesh and soft cushioning for all-day comfort.',
      sizes: [39, 40, 41, 42, 43],
      colors: [
        Color(0xFFFF6342),
        Color(0xFF5B5BF0),
        Color(0xFF2A6F5B),
        Color(0xFF1A1A1A),
      ],
    ),
    Product(
      id: '2',
      name: 'Studio Beat',
      category: 'Audio',
      price: 129,
      variant: 'Indigo',
      bg: Color(0xFFECEEFF),
      art: ProductArtType.headphones,
      rating: 4.9,
      reviews: 185,
      description: 'Wireless over-ear headphones with crisp studio sound and all-day comfort.',
      sizes: [39, 40, 41, 42, 43],
      colors: [
        Color(0xFF5B5BF0),
        Color(0xFF1A1A1A),
        Color(0xFFFF6342),
        Color(0xFF2A6F5B),
      ],
    ),
    Product(
      id: '3',
      name: 'Pulse Watch',
      category: 'Watches',
      price: 149,
      variant: 'Green',
      bg: Color(0xFFE4F2EE),
      art: ProductArtType.watch,
      rating: 4.7,
      reviews: 142,
      description: 'Minimalist everyday watch with precision dial and soft silicone strap.',
      sizes: [39, 40, 41, 42, 43],
      colors: [
        Color(0xFF2A6F5B),
        Color(0xFF1A1A1A),
        Color(0xFFFF6342),
        Color(0xFF5B5BF0),
      ],
    ),
    Product(
      id: '4',
      name: 'City Tote',
      category: 'Bags',
      price: 59,
      variant: 'Tan',
      bg: Color(0xFFFDF3DA),
      art: ProductArtType.tote,
      rating: 4.6,
      reviews: 98,
      description: 'Spacious structured tote bag crafted for daily commutes and errands.',
      sizes: [39, 40, 41, 42, 43],
      colors: [
        Color(0xFFD69426),
        Color(0xFF1A1A1A),
        Color(0xFFFF6342),
        Color(0xFF2A6F5B),
      ],
    ),
  ];

  final wishlistIds = <String>{'1', '2', '3', '4'}.obs;

  late final RxList<CartItem> cart = <CartItem>[
    CartItem(product: products[0], variant: products[0].variant),
    CartItem(product: products[1], variant: products[1].variant),
    CartItem(product: products[2], variant: products[2].variant),
  ].obs;

  List<Product> get filteredProducts {
    final q = searchQuery.value.trim().toLowerCase();
    return products.where((p) {
      final catOk =
          selectedCategory.value == 'All' ||
          p.category == selectedCategory.value;
      final qOk =
          q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
      return catOk && qOk;
    }).toList();
  }

  List<Product> get wishlistProducts =>
      products.where((p) => wishlistIds.contains(p.id)).toList();

  bool isWishlisted(String id) => wishlistIds.contains(id);

  void toggleWishlist(String id) {
    if (!wishlistIds.add(id)) wishlistIds.remove(id);
  }

  void addToCart(Product p, {int qty = 1, String? variant}) {
    final v = variant ?? p.variant;
    final i = cart.indexWhere((e) => e.product.id == p.id && e.variant == v);
    if (i >= 0) {
      cart[i].qty += qty;
      cart.refresh();
    } else {
      cart.add(CartItem(product: p, variant: v, qty: qty));
    }
  }

  void incQty(int i) {
    cart[i].qty++;
    cart.refresh();
  }

  void decQty(int i) {
    if (cart[i].qty > 1) {
      cart[i].qty--;
      cart.refresh();
    } else {
      cart.removeAt(i);
    }
  }

  void removeCart(int i) => cart.removeAt(i);

  int get totalCartItems => cart.fold(0, (s, e) => s + e.qty);

  double get subtotal => cart.fold(0, (s, e) => s + e.product.price * e.qty);

  double get delivery => cart.isEmpty ? 0.0 : 5.0;

  double get total => subtotal + delivery;
}
