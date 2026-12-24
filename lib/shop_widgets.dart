import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'cart_screen.dart';
import 'product_detail_screen.dart';
import 'shop_controller.dart';

const kBg = Color(0xFFFAF9F7);
const kPrimary = Color(0xFFFF6342);
const kDark = Color(0xFF1A1A1A);
const kMuted = Color(0xFF7A7A7A);
const kBorder = Color(0xFFE8E6E3);

class BackBoxButton extends StatelessWidget {
  const BackBoxButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: Get.back,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: kBorder),
        ),
        child: const Icon(Icons.chevron_left_rounded, color: kDark, size: 24),
      ),
    );
  }
}

class ProductArt extends StatelessWidget {
  const ProductArt({
    super.key,
    required this.type,
    this.size = 64,
    this.darkBanner = false,
  });

  final ProductArtType type;
  final double size;
  final bool darkBanner;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _ArtPainter(type, darkBanner),
    );
  }
}

class _ArtPainter extends CustomPainter {
  _ArtPainter(this.type, this.darkBanner);

  final ProductArtType type;
  final bool darkBanner;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    switch (type) {
      case ProductArtType.shoe:
        canvas.drawOval(
          Rect.fromLTWH(w * 0.1, h * 0.74, w * 0.8, h * 0.1),
          Paint()..color = const Color(0x22000000),
        );
        final upper = Path()
          ..moveTo(w * 0.14, h * 0.66)
          ..lineTo(w * 0.16, h * 0.42)
          ..quadraticBezierTo(w * 0.22, h * 0.34, w * 0.32, h * 0.44)
          ..lineTo(w * 0.42, h * 0.34)
          ..quadraticBezierTo(w * 0.48, h * 0.32, w * 0.66, h * 0.5)
          ..quadraticBezierTo(w * 0.88, h * 0.52, w * 0.88, h * 0.66)
          ..close();
        canvas.drawPath(upper, Paint()..color = kPrimary);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.13, h * 0.65, w * 0.76, h * 0.11),
            Radius.circular(h * 0.05),
          ),
          Paint()..color = kDark,
        );
        final lace = Paint()
          ..color = Colors.white
          ..strokeWidth = w * 0.045
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(
          Offset(w * 0.45, h * 0.42),
          Offset(w * 0.53, h * 0.5),
          lace,
        );
        canvas.drawLine(
          Offset(w * 0.53, h * 0.45),
          Offset(w * 0.61, h * 0.52),
          lace,
        );
      case ProductArtType.headphones:
        final band = Paint()
          ..color = darkBanner ? Colors.white : kDark
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.085
          ..strokeCap = StrokeCap.round;
        canvas.drawArc(
          Rect.fromLTWH(w * 0.18, h * 0.18, w * 0.64, h * 0.68),
          3.14159,
          3.14159,
          false,
          band,
        );
        final cupPaint = Paint()..color = const Color(0xFF5B5BF0);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.12, h * 0.5, w * 0.19, h * 0.34),
            Radius.circular(w * 0.1),
          ),
          cupPaint,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.69, h * 0.5, w * 0.19, h * 0.34),
            Radius.circular(w * 0.1),
          ),
          cupPaint,
        );
      case ProductArtType.watch:
        final strap = Paint()..color = const Color(0xFF2A6F5B);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.36, h * 0.08, w * 0.28, h * 0.84),
            Radius.circular(w * 0.08),
          ),
          strap,
        );
        canvas.drawCircle(
          Offset(w * 0.5, h * 0.5),
          w * 0.26,
          Paint()..color = kDark,
        );
        canvas.drawCircle(
          Offset(w * 0.5, h * 0.5),
          w * 0.18,
          Paint()..color = Colors.white,
        );
        final hand = Paint()
          ..color = kPrimary
          ..strokeWidth = w * 0.045
          ..strokeCap = StrokeCap.round;
        canvas.drawLine(
          Offset(w * 0.5, h * 0.5),
          Offset(w * 0.5, h * 0.37),
          hand,
        );
        canvas.drawLine(
          Offset(w * 0.5, h * 0.5),
          Offset(w * 0.59, h * 0.56),
          hand,
        );
      case ProductArtType.tote:
        final handle = Paint()
          ..color = kDark
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * 0.075
          ..strokeCap = StrokeCap.round;
        canvas.drawArc(
          Rect.fromLTWH(w * 0.34, h * 0.14, w * 0.32, h * 0.34),
          3.14159,
          3.14159,
          false,
          handle,
        );
        final body = Path()
          ..moveTo(w * 0.22, h * 0.34)
          ..lineTo(w * 0.78, h * 0.34)
          ..lineTo(w * 0.85, h * 0.84)
          ..lineTo(w * 0.15, h * 0.84)
          ..close();
        canvas.drawPath(body, Paint()..color = const Color(0xFFD69426));
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.38, h * 0.52, w * 0.24, h * 0.13),
            Radius.circular(h * 0.065),
          ),
          Paint()..color = const Color(0xFFFDF3DA),
        );
    }
  }

  @override
  bool shouldRepaint(covariant _ArtPainter oldDelegate) =>
      oldDelegate.type != type || oldDelegate.darkBanner != darkBanner;
}

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.controller,
  });

  final Product product;
  final ShopController controller;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailScreen(product: product)),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFF1EFEA)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: product.bg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Stack(
                  children: [
                    Center(child: ProductArt(type: product.art, size: 70)),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Obx(() {
                        final liked = controller.isWishlisted(product.id);
                        return GestureDetector(
                          onTap: () => controller.toggleWishlist(product.id),
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              liked
                                  ? Icons.favorite
                                  : Icons.favorite_border_rounded,
                              color: kPrimary,
                              size: 16,
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: kDark,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              product.category,
              style: const TextStyle(fontSize: 12, color: kMuted),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$${product.price.toInt()}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: kDark,
                  ),
                ),
                GestureDetector(
                  onTap: () => controller.addToCart(product),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: kDark,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ShopBottomNav extends StatelessWidget {
  const ShopBottomNav({super.key, required this.controller});

  final ShopController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEAE8E5))),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62,
          child: Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _item(
                  icon: Icons.home_outlined,
                  label: 'Home',
                  active: controller.tabIndex.value == 0,
                  onTap: () => controller.tabIndex.value = 0,
                ),
                _item(
                  icon: Icons.favorite_border_rounded,
                  label: 'Wishlist',
                  active: controller.tabIndex.value == 1,
                  onTap: () => controller.tabIndex.value = 1,
                ),
                _item(
                  icon: Icons.shopping_bag_outlined,
                  label: 'Cart',
                  active: false,
                  onTap: () => Get.to(() => const CartScreen()),
                ),
                _item(
                  icon: Icons.person_outline_rounded,
                  label: 'Profile',
                  active: controller.tabIndex.value == 3,
                  onTap: () => controller.tabIndex.value = 3,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _item({
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    final color = active ? kPrimary : kMuted;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
