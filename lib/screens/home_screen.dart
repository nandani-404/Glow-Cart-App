import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/app_provider.dart';
import '../data/models/product.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final PageController _bannerController = PageController();
  Timer? _bannerTimer;
  int _currentBanner = 0;

  // Flash sale countdown
  late Timer _flashTimer;
  Duration _flashRemaining = const Duration(hours: 5, minutes: 32, seconds: 18);

  @override
  void initState() {
    super.initState();
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_bannerController.hasClients) {
        final provider = Provider.of<AppProvider>(context, listen: false);
        _currentBanner = (_currentBanner + 1) % provider.banners.length;
        _bannerController.animateToPage(
          _currentBanner,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });

    _flashTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_flashRemaining.inSeconds > 0) {
          _flashRemaining = _flashRemaining - const Duration(seconds: 1);
        }
      });
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _flashTimer.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // App Bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hey, Nandani! 👋',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: isDark ? Colors.white70 : GlowCartColors.greyText,
                            ),
                          ),
                          Text(
                            'Find Your Glow ✨',
                            style: GoogleFonts.poppins(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : GlowCartColors.darkText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Stack(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: isDark ? GlowCartColors.darkCard : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: GlowCartColors.blushPink.withValues(alpha: 0.15),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.notifications_outlined,
                            color: isDark ? GlowCartColors.darkPrimary : GlowCartColors.darkText,
                          ),
                        ),
                        Positioned(
                          right: 8,
                          top: 8,
                          child: Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              color: GlowCartColors.deepRose,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Search bar
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: isDark ? GlowCartColors.darkCard : Colors.white,
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: GlowCartColors.blushPink.withValues(alpha: 0.1),
                        blurRadius: 15,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 16),
                      Icon(Icons.search, color: GlowCartColors.blushPink),
                      const SizedBox(width: 12),
                      Text(
                        'Search for products...',
                        style: GoogleFonts.poppins(
                          color: GlowCartColors.greyText,
                          fontSize: 14,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 40,
                        height: 40,
                        margin: const EdgeInsets.only(right: 6),
                        decoration: BoxDecoration(
                          gradient: GlowCartColors.pinkGradient,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.tune, color: Colors.white, size: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Banners
            SliverToBoxAdapter(
              child: SizedBox(
                height: 180,
                child: Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: PageView.builder(
                    controller: _bannerController,
                    itemCount: provider.banners.length,
                    itemBuilder: (context, index) {
                      final banner = provider.banners[index];
                      // Check if it's the Summer Sale banner
                      bool isSummerSale = banner['title']!.contains('Summer Sale');
                      
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: isSummerSale 
                              ? [const Color(0xFFADD8E6), const Color(0xFF87CEEB)] // Light Blue for Summer Sale
                              : [
                                  Color(int.parse('0xFF${banner['color1']!.substring(1)}')),
                                  Color(int.parse('0xFF${banner['color2']!.substring(1)}')),
                                ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: isSummerSale 
                                ? const Color(0xFF87CEEB).withOpacity(0.3)
                                : Color(int.parse('0xFF${banner['color1']!.substring(1)}')).withValues(alpha: 0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            // Decorative circles (keep for other banners)
                            if (!isSummerSale) ...[
                              Positioned(
                                right: -30,
                                top: -30,
                                child: Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.1),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 30,
                                bottom: -40,
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.08),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                            
                            // Specific image for Summer Sale
                            if (isSummerSale)
                              Positioned(
                                right: -10, // Pull slightly right to ensure full bleed or close to edge
                                top: 0,
                                bottom: 0,
                                width: 170, // Increased width
                                child: ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topRight: Radius.circular(24),
                                    bottomRight: Radius.circular(24),
                                  ),
                                  child: Image.asset(
                                    'assets/images/summer_sales.png',
                                    fit: BoxFit.fitHeight, // Fill vertical space
                                  ),
                                ),
                              ),

                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), // Reduced padding
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min, // Ensure minimum size
                                children: [
                                  SizedBox(
                                    width: isSummerSale ? 160 : null, // Adjusted text width
                                    child: Text(
                                      banner['title']!,
                                      style: GoogleFonts.poppins(
                                        fontSize: 20, // Slightly reduced font size
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                        height: 1.2, // Tighter line height
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(height: 4), // Reduced spacing
                                  SizedBox(
                                    width: isSummerSale ? 160 : null,
                                    child: Text(
                                      banner['subtitle']!,
                                      style: GoogleFonts.poppins(
                                        fontSize: 13, // Slightly reduced font size
                                        color: Colors.white.withValues(alpha: 0.9),
                                        height: 1.2,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(height: 8), // Reduced spacing
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6), // Compact button
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      'Shop Now',
                                      style: GoogleFonts.poppins(
                                        fontSize: 11, // Reduced font size
                                        fontWeight: FontWeight.w600,
                                        color: isSummerSale 
                                          ? const Color(0xFF87CEEB)
                                          : Color(int.parse('0xFF${banner['color1']!.substring(1)}')),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // Banner dots
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    provider.banners.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: _currentBanner == index ? 24 : 8,
                      height: 8,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        color: _currentBanner == index
                            ? GlowCartColors.deepRose
                            : GlowCartColors.blushPink.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Categories
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Categories 🌸',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : GlowCartColors.darkText,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        provider.setTabIndex(1); // Navigate to Categories tab
                      },
                      child: Text(
                        'See All',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: GlowCartColors.deepRose,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: provider.categories.length,
                  itemBuilder: (context, index) {
                    final cat = provider.categories[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/product-listing', arguments: cat.name);
                      },
                      child: Container(
                        width: 80,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        child: Column(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    GlowCartColors.blushPink.withValues(alpha: 0.15),
                                    GlowCartColors.lavender.withValues(alpha: 0.15),
                                  ],
                                ),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: GlowCartColors.blushPink.withValues(alpha: 0.2),
                                  width: 1.5,
                                ),
                              ),
                              child: Center(
                                child: Text(cat.icon, style: const TextStyle(fontSize: 26)),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              cat.name,
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: isDark ? Colors.white70 : GlowCartColors.darkText,
                              ),
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Flash Sale
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: GlowCartColors.pinkGradient,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: GlowCartColors.deepRose.withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Text('⚡', style: TextStyle(fontSize: 28)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Flash Sale!',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Up to 60% OFF',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${_flashRemaining.inHours.toString().padLeft(2, '0')}:${(_flashRemaining.inMinutes % 60).toString().padLeft(2, '0')}:${(_flashRemaining.inSeconds % 60).toString().padLeft(2, '0')}',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Trending Products
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Trending Now 🔥',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : GlowCartColors.darkText,
                      ),
                    ),
                    Text(
                      'See All',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: GlowCartColors.deepRose,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.62,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final product = provider.trendingProducts[index];
                    return ProductCard(product: product);
                  },
                  childCount: provider.trendingProducts.length,
                ),
              ),
            ),

            // New Arrivals
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'New Arrivals ✨',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : GlowCartColors.darkText,
                      ),
                    ),
                    Text(
                      'See All',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: GlowCartColors.deepRose,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.62,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final product = provider.newProducts[index];
                    return ProductCard(product: product);
                  },
                  childCount: provider.newProducts.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
