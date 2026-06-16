import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/app_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('My Cart 🛒', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        automaticallyImplyLeading: false,
        actions: [
          if (provider.cartItems.isNotEmpty)
            TextButton(
              onPressed: () => provider.clearCart(),
              child: Text('Clear All', style: GoogleFonts.poppins(color: GlowCartColors.deepRose, fontWeight: FontWeight.w500)),
            ),
        ],
      ),
      body: provider.cartItems.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🛒', style: TextStyle(fontSize: 80)),
                  const SizedBox(height: 20),
                  Text(
                    'Your cart is empty!',
                    style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: isDark ? Colors.white : GlowCartColors.darkText),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Add some sparkle to your cart ✨',
                    style: GoogleFonts.poppins(fontSize: 14, color: GlowCartColors.greyText),
                  ),
                  const SizedBox(height: 24),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: GlowCartColors.pinkGradient,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: ElevatedButton(
                      onPressed: () => provider.setTabIndex(0),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                      child: Text('Start Shopping', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600)),
                    ),
                  ),
                ],
              ),
            )
          : Stack(
              children: [
                ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 300),
                  children: [
                    // Cart items
                    ...List.generate(provider.cartItems.length, (index) {
                      final item = provider.cartItems[index];
                      return Dismissible(
                        key: Key('${item.product.id}_${item.selectedSize}_$index'),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 24),
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: GlowCartColors.error,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Icon(Icons.delete_outline, color: Colors.white, size: 28),
                        ),
                        onDismissed: (_) => provider.removeFromCart(index),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDark ? GlowCartColors.darkCard : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: GlowCartColors.blushPink.withValues(alpha: 0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              // Image
                              Container(
                                width: 90,
                                height: 90,
                                decoration: BoxDecoration(
                                  color: isDark ? GlowCartColors.darkSurface : GlowCartColors.blushPink.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.network(
                                    item.product.imageUrl,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => const Icon(Icons.shopping_bag, color: GlowCartColors.blushPink),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              // Info
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.product.name,
                                      style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Size: ${item.selectedSize}',
                                      style: GoogleFonts.poppins(fontSize: 12, color: GlowCartColors.greyText),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Text(
                                          '₹${item.product.price.toInt()}',
                                          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: GlowCartColors.deepRose),
                                        ),
                                        const Spacer(),
                                        // Quantity stepper
                                        Container(
                                          decoration: BoxDecoration(
                                            color: isDark ? GlowCartColors.darkSurface : GlowCartColors.softCream,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              IconButton(
                                                icon: const Icon(Icons.remove, size: 16),
                                                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                                                padding: EdgeInsets.zero,
                                                onPressed: () => provider.updateQuantity(index, item.quantity - 1),
                                              ),
                                              Text(
                                                '${item.quantity}',
                                                style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
                                              ),
                                              IconButton(
                                                icon: const Icon(Icons.add, size: 16),
                                                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                                                padding: EdgeInsets.zero,
                                                onPressed: () => provider.updateQuantity(index, item.quantity + 1),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    // Coupon
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: isDark ? GlowCartColors.darkCard : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(color: GlowCartColors.blushPink.withValues(alpha: 0.08), blurRadius: 8),
                        ],
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 12),
                          Icon(Icons.local_offer_outlined, color: GlowCartColors.deepRose, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Enter coupon code',
                                hintStyle: GoogleFonts.poppins(fontSize: 14, color: GlowCartColors.greyText),
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              gradient: GlowCartColors.pinkGradient,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text('Apply', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                // Bottom summary (glassmorphism)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: ClipRRect(
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
                        decoration: BoxDecoration(
                          color: (isDark ? GlowCartColors.darkSurface : Colors.white).withValues(alpha: 0.85),
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, -4)),
                          ],
                          border: Border(
                            top: BorderSide(color: GlowCartColors.blushPink.withValues(alpha: 0.2), width: 1),
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _summaryRow('Subtotal', '₹${provider.cartTotal.toInt()}', isDark: isDark),
                            const SizedBox(height: 8),
                            _summaryRow('Discount', '-₹${provider.cartDiscount.toInt()}', isDiscount: true, isDark: isDark),
                            const SizedBox(height: 8),
                            _summaryRow('Delivery', 'FREE', isDelivery: true, isDark: isDark),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Divider(color: GlowCartColors.blushPink.withValues(alpha: 0.2)),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Total', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                                Text(
                                  '₹${provider.cartTotal.toInt()}',
                                  style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: GlowCartColors.deepRose),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              height: 54,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: GlowCartColors.pinkGradient,
                                  borderRadius: BorderRadius.circular(18),
                                  boxShadow: [
                                    BoxShadow(color: GlowCartColors.deepRose.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 6)),
                                  ],
                                ),
                                child: ElevatedButton(
                                  onPressed: () => Navigator.pushNamed(context, '/address'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                                  ),
                                  child: Text(
                                    'Proceed to Checkout 💖',
                                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isDiscount = false, bool isDelivery = false, bool isDark = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 14, color: GlowCartColors.greyText)),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isDiscount
                ? GlowCartColors.success
                : isDelivery
                    ? GlowCartColors.success
                    : (isDark ? Colors.white : GlowCartColors.darkText),
          ),
        ),
      ],
    );
  }
}
