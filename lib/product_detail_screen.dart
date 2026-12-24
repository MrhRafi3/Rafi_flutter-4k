import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'cart_screen.dart';
import 'shop_controller.dart';
import 'shop_widgets.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final _shop = Get.find<ShopController>();
  late int _size = widget.product.sizes[2];
  int _color = 0;
  int _qty = 1;

  @override
  Widget build(BuildContext context) {
    final p = widget.product;

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Row(
            children: [
              Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: kBorder),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        if (_qty > 1) setState(() => _qty--);
                      },
                      icon: const Icon(Icons.remove, size: 18, color: kDark),
                    ),
                    Text(
                      '$_qty',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: kDark,
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() => _qty++),
                      icon: const Icon(Icons.add, size: 18, color: kDark),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      _shop.addToCart(p, qty: _qty);
                      Get.to(() => const CartScreen());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Add to Cart',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 270,
                color: p.bg,
                padding: const EdgeInsets.all(20),
                child: Stack(
                  children: [
                    Center(child: ProductArt(type: p.art, size: 150)),
                    const Positioned(top: 0, left: 0, child: BackBoxButton()),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Obx(() {
                        final liked = _shop.isWishlisted(p.id);
                        return GestureDetector(
                          onTap: () => _shop.toggleWishlist(p.id),
                          child: Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(
                              liked
                                  ? Icons.favorite
                                  : Icons.favorite_border_rounded,
                              color: kPrimary,
                              size: 20,
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.name,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w800,
                                  color: kDark,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Rating ${p.rating}  (${p.reviews} reviews)',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: kMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '\$${p.price.toInt()}',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: kPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Select Size',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: kDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: p.sizes.map((s) {
                        final active = _size == s;
                        return GestureDetector(
                          onTap: () => setState(() => _size = s),
                          child: Container(
                            width: 48,
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: active ? kDark : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: active ? kDark : kBorder,
                              ),
                            ),
                            child: Text(
                              '$s',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: active ? Colors.white : kDark,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Color',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: kDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: List.generate(p.colors.length, (i) {
                        final active = _color == i;
                        return GestureDetector(
                          onTap: () => setState(() => _color = i),
                          child: Container(
                            margin: const EdgeInsets.only(right: 12),
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: active
                                  ? Border.all(color: kDark, width: 2)
                                  : null,
                            ),
                            child: CircleAvatar(
                              radius: 14,
                              backgroundColor: p.colors[i],
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Description',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: kDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      p.description,
                      style: const TextStyle(
                        fontSize: 13,
                        color: kMuted,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
