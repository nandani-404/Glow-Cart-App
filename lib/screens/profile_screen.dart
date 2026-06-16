import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/app_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Profile 👩', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Avatar section
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    GlowCartColors.blushPink.withValues(alpha: isDark ? 0.3 : 0.15),
                    GlowCartColors.lavender.withValues(alpha: isDark ? 0.3 : 0.15),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      gradient: GlowCartColors.pinkGradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: GlowCartColors.deepRose.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 6)),
                      ],
                    ),
                    child: Center(
                      child: Text('S', style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Sarah Johnson', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                        Text('sarah@glowcart.com', style: GoogleFonts.poppins(fontSize: 13, color: GlowCartColors.greyText)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: (isDark ? GlowCartColors.darkCard : Colors.white).withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(Icons.edit_outlined, color: GlowCartColors.deepRose, size: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Menu items
            _menuItem(context, Icons.shopping_bag_outlined, 'My Orders', '${provider.orders.length} orders', () {
              Navigator.pushNamed(context, '/order-history');
            }, isDark),
            _menuItem(context, Icons.location_on_outlined, 'Saved Addresses', '${provider.addresses.length} addresses', () {
              Navigator.pushNamed(context, '/address');
            }, isDark),
            _menuItem(context, Icons.favorite_outline, 'Wishlist', '${provider.wishlistItems.length} items', () {
              provider.setTabIndex(2);
            }, isDark),
            _menuItem(context, Icons.payment_outlined, 'Payment Methods', '2 cards saved', () {}, isDark),
            _menuItem(context, Icons.help_outline, 'Help & Support', 'FAQ, Contact', () {}, isDark),
            _menuItem(context, Icons.info_outline, 'About GlowCart', 'v1.0.0', () {}, isDark),
            const SizedBox(height: 16),
            // Dark mode toggle
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              decoration: BoxDecoration(
                color: isDark ? GlowCartColors.darkCard : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: GlowCartColors.blushPink.withValues(alpha: 0.08), blurRadius: 10),
                ],
              ),
              child: SwitchListTile(
                title: Row(
                  children: [
                    Icon(isDark ? Icons.dark_mode : Icons.light_mode, color: GlowCartColors.deepRose),
                    const SizedBox(width: 12),
                    Text(
                      isDark ? 'Pink Night Mode 🌙' : 'Light Mode ☀️',
                      style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                value: provider.isDarkMode,
                onChanged: (_) => provider.toggleDarkMode(),
                activeColor: GlowCartColors.deepRose,
                contentPadding: EdgeInsets.zero,
              ),
            ),
            const SizedBox(height: 16),
            // Logout
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
                icon: const Icon(Icons.logout, color: GlowCartColors.deepRose),
                label: Text('Logout', style: GoogleFonts.poppins(color: GlowCartColors.deepRose, fontWeight: FontWeight.w600)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: GlowCartColors.deepRose),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(BuildContext context, IconData icon, String title, String subtitle, VoidCallback onTap, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? GlowCartColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: GlowCartColors.blushPink.withValues(alpha: 0.08), blurRadius: 10, offset: const Offset(0, 3)),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [GlowCartColors.blushPink.withValues(alpha: 0.15), GlowCartColors.lavender.withValues(alpha: 0.15)],
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: GlowCartColors.deepRose, size: 22),
        ),
        title: Text(title, style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500)),
        subtitle: Text(subtitle, style: GoogleFonts.poppins(fontSize: 12, color: GlowCartColors.greyText)),
        trailing: Icon(Icons.chevron_right, color: GlowCartColors.greyText),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
