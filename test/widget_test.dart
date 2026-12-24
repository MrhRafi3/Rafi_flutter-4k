import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'package:exam/home_screen.dart';
import 'package:exam/main.dart';
import 'package:exam/shop_controller.dart';

void main() {
  tearDown(Get.reset);

  testWidgets('LoginScreen renders and toggles password visibility', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();

    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });

  testWidgets('LoginScreen navigates to SignUpScreen and back', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    final signUpFinder = find.text('Sign Up');
    await tester.ensureVisible(signUpFinder);
    await tester.tap(signUpFinder);
    await tester.pumpAndSettle();

    expect(find.text('Create account'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);

    final signInFinder = find.text('Sign In');
    await tester.ensureVisible(signInFinder);
    await tester.tap(signInFinder);
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets(
    'Home, ProductDetail, Cart, Checkout, and Wishlist screens work',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(navigatorKey: Get.key, home: const HomeScreen()),
      );

      expect(find.text('Find your style'), findsOneWidget);
      expect(find.text('Up to 40% Off'), findsOneWidget);
      expect(find.text('Air Runner'), findsOneWidget);

      await tester.ensureVisible(find.text('Air Runner'));
      await tester.tap(find.text('Air Runner'));
      await tester.pumpAndSettle();

      expect(find.text('Select Size'), findsOneWidget);
      expect(find.text('Add to Cart'), findsOneWidget);

      await tester.ensureVisible(find.text('Add to Cart'));
      await tester.tap(find.text('Add to Cart'));
      await tester.pumpAndSettle();

      expect(find.text('My Cart (4)'), findsOneWidget);
      expect(find.text('Checkout'), findsOneWidget);

      await tester.ensureVisible(find.text('Checkout'));
      await tester.tap(find.text('Checkout'));
      await tester.pumpAndSettle();

      expect(find.text('Checkout'), findsOneWidget);
      expect(find.text('Place Order'), findsOneWidget);

      Get.back();
      await tester.pumpAndSettle();
      Get.back();
      await tester.pumpAndSettle();
      Get.back();
      await tester.pumpAndSettle();

      await tester.tap(find.text('Wishlist'));
      await tester.pumpAndSettle();

      expect(find.text('My Wishlist'), findsOneWidget);
      expect(find.text('4 items'), findsOneWidget);

      Get.find<ShopController>().wishlistIds.clear();
      await tester.pumpAndSettle();

      expect(find.text('Your wishlist is empty'), findsOneWidget);
      expect(find.text('Explore Products'), findsOneWidget);

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      expect(find.text('My Profile'), findsOneWidget);
      expect(find.text('Rahim Hasan'), findsOneWidget);
      expect(find.text('Edit Profile'), findsOneWidget);
      expect(find.text('Log Out'), findsOneWidget);

      await tester.ensureVisible(find.text('Log Out'));
      await tester.tap(find.text('Log Out'));
      await tester.pumpAndSettle();

      expect(find.text('Welcome back'), findsOneWidget);
    },
  );
}
