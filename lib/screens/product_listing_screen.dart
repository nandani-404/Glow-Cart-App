import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/app_provider.dart';
import '../widgets/product_card.dart';

class ProductListingScreen extends StatefulWidget {
  final String category;

  const ProductListingScreen({super.key, required this.category});

  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  String _sortBy = 'Popular';
  bool _isGridView = true;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final products = provider.getProductsByCategory(widget.category);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? GlowCartColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10),
              ],
            ),
            child: const Icon(Icons.arrow_back_ios_new, size: 16),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Filter & Sort bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              children: [
                // Filter button
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: isDark ? GlowCartColors.darkCard : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(color: GlowCartColors.blushPink.withValues(alpha: 0.1), blurRadius: 8),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.filter_list, color: GlowCartColors.deepRose, size: 18),
                      const SizedBox(width: 6),
                      Text('Filter', style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // Sort dropdown
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: isDark ? GlowCartColors.darkCard : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(color: GlowCartColors.blushPink.withValues(alpha: 0.1), blurRadius: 8),
                      ],
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _sortBy,
                        isExpanded: true,
                        icon: Icon(Icons.keyboard_arrow_down, color: GlowCartColors.deepRose),
                        style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500, color: isDark ? Colors.white : GlowCartColors.darkText),
                        items: ['Popular', 'Price: Low-High', 'Price: High-Low', 'Rating']
                            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                            .toList(),
                        onChanged: (val) => setState(() => _sortBy = val!),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Grid toggle
                GestureDetector(
                  onTap: () => setState(() => _isGridView = !_isGridView),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isDark ? GlowCartColors.darkCard : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(color: GlowCartColors.blushPink.withValues(alpha: 0.1), blurRadius: 8),
                      ],
                    ),
                    child: Icon(
                      _isGridView ? Icons.grid_view : Icons.list,
                      color: GlowCartColors.deepRose,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Results count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              children: [
                Text(
                  '${products.length} Products Found',
                  style: GoogleFonts.poppins(fontSize: 13, color: GlowCartColors.greyText),
                ),
              ],
            ),
          ),
          // Products grid
          Expanded(
            child: products.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('🛍️', style: TextStyle(fontSize: 60)),
                        const SizedBox(height: 16),
                        Text(
                          'No products found',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: GlowCartColors.greyText,
                          ),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(20),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: _isGridView ? 2 : 1,
                      childAspectRatio: _isGridView ? 0.62 : 1.8,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                    ),
                    itemCount: products.length,
                    itemBuilder: (context, index) => ProductCard(product: products[index]),
                  ),
          ),
        ],
      ),
    );
  }
}
