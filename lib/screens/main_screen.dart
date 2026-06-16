import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/app_provider.dart';
import 'home_screen.dart';
import 'categories_screen.dart';
import 'wishlist_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with SingleTickerProviderStateMixin {
  final _screens = const [
    HomeScreen(),
    CategoriesScreen(),
    WishlistScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final index = provider.currentTabIndex;

    return Scaffold(
      body: IndexedStack(
        index: index,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDark ? GlowCartColors.darkSurface : Colors.white,
          boxShadow: [
            BoxShadow(
              color: GlowCartColors.blushPink.withValues(alpha: 0.15),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: BottomNavigationBar(
            currentIndex: index,
            onTap: (i) => provider.setTabIndex(i),
            type: BottomNavigationBarType.fixed,
            backgroundColor: isDark ? GlowCartColors.darkSurface : Colors.white,
            selectedItemColor: GlowCartColors.deepRose,
            unselectedItemColor: GlowCartColors.greyText,
            selectedLabelStyle: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600),
            unselectedLabelStyle: GoogleFonts.poppins(fontSize: 11),
            elevation: 0,
            items: [
              _navItem(Icons.home_outlined, Icons.home, 'Home', 0, index),
              _navItem(Icons.grid_view_outlined, Icons.grid_view, 'Categories', 1, index),
              _navItem(Icons.favorite_border, Icons.favorite, 'Wishlist', 2, index),
              BottomNavigationBarItem(
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(index == 3 ? Icons.shopping_cart : Icons.shopping_cart_outlined),
                    if (provider.cartItemCount > 0)
                      Positioned(
                        right: -8,
                        top: -4,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: GlowCartColors.deepRose,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${provider.cartItemCount}',
                            style: GoogleFonts.poppins(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                  ],
                ),
                label: 'Cart',
              ),
              _navItem(Icons.person_outline, Icons.person, 'Profile', 4, index),
            ],
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _navItem(IconData inactive, IconData active, String label, int i, int current) {
    return BottomNavigationBarItem(
      icon: Column(
        children: [
          Icon(current == i ? active : inactive),
          if (current == i)
            Container(
              margin: const EdgeInsets.only(top: 4),
              width: 20,
              height: 3,
              decoration: BoxDecoration(
                color: GlowCartColors.deepRose,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
        ],
      ),
      label: label,
    );
  }
}
