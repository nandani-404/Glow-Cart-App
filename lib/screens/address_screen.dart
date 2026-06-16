import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/app_provider.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Select Address 📍', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ...provider.addresses.map((addr) => Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? GlowCartColors.darkCard : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: addr.isDefault ? Border.all(color: GlowCartColors.deepRose, width: 2) : null,
              boxShadow: [BoxShadow(color: GlowCartColors.blushPink.withValues(alpha: 0.1), blurRadius: 10)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.location_on, color: GlowCartColors.deepRose),
                    const SizedBox(width: 8),
                    Text(addr.name, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    const Spacer(),
                    if (addr.isDefault) Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: GlowCartColors.deepRose.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                      child: Text('Default', style: GoogleFonts.poppins(fontSize: 11, color: GlowCartColors.deepRose, fontWeight: FontWeight.w600)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text('${addr.addressLine1}\n${addr.city}, ${addr.state} - ${addr.pincode}', style: GoogleFonts.poppins(fontSize: 13, color: GlowCartColors.greyText, height: 1.5)),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: DecoratedBox(
                    decoration: BoxDecoration(gradient: GlowCartColors.pinkGradient, borderRadius: BorderRadius.circular(14)),
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/payment'),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                      child: Text('Deliver Here', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600)),
                    ),
                  ),
                ),
              ],
            ),
          )),
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: GlowCartColors.blushPink.withValues(alpha: 0.3)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_circle_outline, color: GlowCartColors.deepRose),
                  const SizedBox(width: 8),
                  Text('Add New Address', style: GoogleFonts.poppins(color: GlowCartColors.deepRose, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
