import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/app_provider.dart';
import '../data/models/product.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _currentImage = 0;
  String _selectedSize = 'M';
  int _selectedColorIndex = 0;
  int _quantity = 1;
  bool _descExpanded = false;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final product = widget.product;
    final allImages = product.images.isNotEmpty ? product.images : [product.imageUrl];

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // Image carousel
              SliverToBoxAdapter(
                child: Stack(
                  children: [
                    SizedBox(
                      height: 400,
                      child: PageView.builder(
                        onPageChanged: (i) => setState(() => _currentImage = i),
                        itemCount: allImages.length,
                        itemBuilder: (context, index) {
                          return Container(
                            color: isDark ? GlowCartColors.darkSurface : GlowCartColors.blushPink.withValues(alpha: 0.08),
                            child: Image.network(
                              allImages[index],
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Center(
                                child: Icon(Icons.shopping_bag, size: 80, color: GlowCartColors.blushPink.withValues(alpha: 0.3)),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    // Back button
                    Positioned(
                      top: MediaQuery.of(context).padding.top + 8,
                      left: 16,
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: (isDark ? GlowCartColors.darkCard : Colors.white).withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)],
                          ),
                          child: const Icon(Icons.arrow_back_ios_new, size: 18),
                        ),
                      ),
                    ),
                    // Share button
                    Positioned(
                      top: MediaQuery.of(context).padding.top + 8,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: (isDark ? GlowCartColors.darkCard : Colors.white).withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8)],
                        ),
                        child: const Icon(Icons.share_outlined, size: 18),
                      ),
                    ),
                    // Dot indicator
                    Positioned(
                      bottom: 16,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          allImages.length,
                          (i) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: _currentImage == i ? 24 : 8,
                            height: 8,
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            decoration: BoxDecoration(
                              color: _currentImage == i ? GlowCartColors.deepRose : Colors.white.withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Product info
              SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                    color: isDark ? GlowCartColors.darkBg : GlowCartColors.softCream,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  transform: Matrix4.translationValues(0, -20, 0),
                  padding: const EdgeInsets.fromLTRB(24, 28, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Brand & Name
                      Text(
                        product.brand,
                        style: GoogleFonts.poppins(fontSize: 13, color: GlowCartColors.greyText, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.name,
                        style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: isDark ? Colors.white : GlowCartColors.darkText),
                      ),
                      const SizedBox(height: 12),
                      // Rating
                      Row(
                        children: [
                          ...List.generate(5, (i) {
                            return Icon(
                              i < product.rating.floor() ? Icons.star : (i < product.rating ? Icons.star_half : Icons.star_border),
                              color: GlowCartColors.gold,
                              size: 20,
                            );
                          }),
                          const SizedBox(width: 8),
                          Text(
                            '${product.rating} (${product.reviewCount} reviews)',
                            style: GoogleFonts.poppins(fontSize: 13, color: GlowCartColors.greyText),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Price
                      Row(
                        children: [
                          Text(
                            '₹${product.price.toInt()}',
                            style: GoogleFonts.poppins(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: GlowCartColors.deepRose,
                            ),
                          ),
                          const SizedBox(width: 12),
                          if (product.discount > 0)
                            Text(
                              '₹${product.originalPrice.toInt()}',
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                color: GlowCartColors.greyText,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          const SizedBox(width: 12),
                          if (product.discount > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: GlowCartColors.success.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '${product.discount}% OFF',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: GlowCartColors.success,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // Size selector
                      Text(
                        'Select Size',
                        style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, color: isDark ? Colors.white : GlowCartColors.darkText),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: product.sizes.map((size) {
                          final selected = _selectedSize == size;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedSize = size),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: 48,
                              height: 48,
                              margin: const EdgeInsets.only(right: 12),
                              decoration: BoxDecoration(
                                gradient: selected ? GlowCartColors.pinkGradient : null,
                                color: selected ? null : (isDark ? GlowCartColors.darkCard : Colors.white),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: selected ? Colors.transparent : GlowCartColors.blushPink.withValues(alpha: 0.3),
                                ),
                                boxShadow: selected
                                    ? [BoxShadow(color: GlowCartColors.deepRose.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4))]
                                    : null,
                              ),
                              child: Center(
                                child: Text(
                                  size,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: selected ? Colors.white : (isDark ? Colors.white : GlowCartColors.darkText),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),
                      // Color selector
                      Text(
                        'Select Color',
                        style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, color: isDark ? Colors.white : GlowCartColors.darkText),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: List.generate(product.colors.length, (i) {
                          final color = Color(int.parse('0xFF${product.colors[i].substring(1)}'));
                          final selected = _selectedColorIndex == i;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedColorIndex = i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: 40,
                              height: 40,
                              margin: const EdgeInsets.only(right: 12),
                              decoration: BoxDecoration(
                                color: color,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: selected ? GlowCartColors.deepRose : Colors.transparent,
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 8, offset: const Offset(0, 3)),
                                ],
                              ),
                              child: selected
                                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                                  : null,
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 24),
                      // Quantity
                      Row(
                        children: [
                          Text(
                            'Quantity',
                            style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600, color: isDark ? Colors.white : GlowCartColors.darkText),
                          ),
                          const Spacer(),
                          Container(
                            decoration: BoxDecoration(
                              color: isDark ? GlowCartColors.darkCard : Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: [
                                BoxShadow(color: GlowCartColors.blushPink.withValues(alpha: 0.1), blurRadius: 8),
                              ],
                            ),
                            child: Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove, size: 18),
                                  onPressed: () {
                                    if (_quantity > 1) setState(() => _quantity--);
                                  },
                                ),
                                Text(
                                  '$_quantity',
                                  style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.add, size: 18),
                                  onPressed: () => setState(() => _quantity++),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      // Description
                      GestureDetector(
                        onTap: () => setState(() => _descExpanded = !_descExpanded),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isDark ? GlowCartColors.darkCard : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(color: GlowCartColors.blushPink.withValues(alpha: 0.08), blurRadius: 10),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text('Description', style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
                                  const Spacer(),
                                  Icon(_descExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, color: GlowCartColors.greyText),
                                ],
                              ),
                              if (_descExpanded) ...[
                                const SizedBox(height: 12),
                                Text(
                                  product.description,
                                  style: GoogleFonts.poppins(fontSize: 13, color: GlowCartColors.greyText, height: 1.6),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Reviews preview
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isDark ? GlowCartColors.darkCard : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(color: GlowCartColors.blushPink.withValues(alpha: 0.08), blurRadius: 10),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text('Reviews', style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
                                const Spacer(),
                                Text('See All', style: GoogleFonts.poppins(fontSize: 13, color: GlowCartColors.deepRose, fontWeight: FontWeight.w500)),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _reviewItem('Priya S.', 5, 'Absolutely love this! The quality is amazing and it fits perfectly. 💖'),
                            const SizedBox(height: 12),
                            _reviewItem('Anjali R.', 4, 'Beautiful product, slightly different shade but still gorgeous! ✨'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Bottom bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              decoration: BoxDecoration(
                color: isDark ? GlowCartColors.darkSurface : Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Add to cart
                  Expanded(
                    child: SizedBox(
                      height: 54,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: GlowCartColors.pinkGradient,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(color: GlowCartColors.deepRose.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 6)),
                          ],
                        ),
                        child: ElevatedButton.icon(
                          onPressed: () {
                            for (int i = 0; i < _quantity; i++) {
                              provider.addToCart(product, size: _selectedSize, color: product.colors[_selectedColorIndex]);
                            }
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Added to cart! 🛒', style: GoogleFonts.poppins()),
                                backgroundColor: GlowCartColors.deepRose,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            );
                          },
                          icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
                          label: Text('Add to Cart', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.white)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Buy now
                  SizedBox(
                    height: 54,
                    child: OutlinedButton(
                      onPressed: () {
                        for (int i = 0; i < _quantity; i++) {
                          provider.addToCart(product, size: _selectedSize, color: product.colors[_selectedColorIndex]);
                        }
                        Navigator.pushNamed(context, '/address');
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: GlowCartColors.deepRose, width: 2),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                      ),
                      child: Text('Buy Now', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: GlowCartColors.deepRose)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _reviewItem(String name, int rating, String text) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: GlowCartColors.blushPink.withValues(alpha: 0.2),
          child: Text(
            name[0],
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: GlowCartColors.deepRose),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(name, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w600, color: isDark ? Colors.white : GlowCartColors.darkText)),
                  const Spacer(),
                  ...List.generate(5, (i) => Icon(
                    i < rating ? Icons.star : Icons.star_border,
                    color: GlowCartColors.gold,
                    size: 14,
                  )),
                ],
              ),
              const SizedBox(height: 4),
              Text(text, style: GoogleFonts.poppins(fontSize: 12, color: GlowCartColors.greyText, height: 1.4)),
            ],
          ),
        ),
      ],
    );
  }
}
