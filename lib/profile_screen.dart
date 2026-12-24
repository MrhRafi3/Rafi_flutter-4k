import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'login_screen.dart';
import 'shop_controller.dart';
import 'shop_widgets.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ShopController>();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'My Profile',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: kDark,
                ),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF18181B),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: kPrimary,
                      child: Text(
                        'RH',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Md Rukibul Hasan Rafi',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'mrhrafi99@example.com',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _statCard('12', 'Orders')),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Obx(
                      () => _statCard('${c.wishlistIds.length}', 'Wishlist'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: _statCard('2', 'Coupons')),
                ],
              ),
              const SizedBox(height: 16),
              _menuTile(Icons.person_outline_rounded, 'Edit Profile'),
              _menuTile(Icons.shopping_bag_outlined, 'My Orders'),
              _menuTile(Icons.location_on_outlined, 'Shipping Address'),
              _menuTile(Icons.credit_card_outlined, 'Payment Methods'),
              _menuTile(Icons.notifications_none_rounded, 'Notifications'),
              _menuTile(Icons.help_outline_rounded, 'Help & Support'),
              _menuTile(
                Icons.logout_rounded,
                'Log Out',
                highlight: true,
                onTap: () => Get.offAll(() => const LoginScreen()),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(String value, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF1EFEA)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: kPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: kMuted)),
        ],
      ),
    );
  }

  Widget _menuTile(
    IconData icon,
    String title, {
    bool highlight = false,
    VoidCallback? onTap,
  }) {
    final color = highlight ? kPrimary : kDark;
    return GestureDetector(
      onTap: onTap ?? () {},
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFF1EFEA)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ),
            const Icon(Icons.chevron_right_rounded, color: kMuted, size: 20),
          ],
        ),
      ),
    );
  }
}
