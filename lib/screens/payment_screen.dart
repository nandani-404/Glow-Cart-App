import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/app_provider.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});
  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int _selectedPayment = 0;
  final _methods = [
    {'icon': Icons.account_balance, 'title': 'UPI', 'sub': 'Pay via UPI apps'},
    {'icon': Icons.credit_card, 'title': 'Credit/Debit Card', 'sub': 'Visa, Mastercard, RuPay'},
    {'icon': Icons.money, 'title': 'Cash on Delivery', 'sub': 'Pay when delivered'},
    {'icon': Icons.account_balance_wallet, 'title': 'Wallet', 'sub': 'Paytm, PhonePe'},
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Payment 💳', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text('Select Payment Method', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
                const SizedBox(height: 16),
                ...List.generate(_methods.length, (i) {
                  final m = _methods[i];
                  final sel = _selectedPayment == i;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedPayment = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark ? GlowCartColors.darkCard : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: sel ? GlowCartColors.deepRose : Colors.transparent, width: 2),
                        boxShadow: [BoxShadow(color: GlowCartColors.blushPink.withValues(alpha: sel ? 0.2 : 0.08), blurRadius: 10)],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 44, height: 44,
                            decoration: BoxDecoration(
                              gradient: sel ? GlowCartColors.pinkGradient : null,
                              color: sel ? null : GlowCartColors.blushPink.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(m['icon'] as IconData, color: sel ? Colors.white : GlowCartColors.deepRose, size: 22),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(m['title'] as String, style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
                                Text(m['sub'] as String, style: GoogleFonts.poppins(fontSize: 12, color: GlowCartColors.greyText)),
                              ],
                            ),
                          ),
                          Container(
                            width: 24, height: 24,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: sel ? GlowCartColors.deepRose : GlowCartColors.greyText, width: 2),
                              color: sel ? GlowCartColors.deepRose : Colors.transparent,
                            ),
                            child: sel ? const Icon(Icons.check, color: Colors.white, size: 14) : null,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 20),
                // Order summary
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? GlowCartColors.darkCard : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: GlowCartColors.blushPink.withValues(alpha: 0.08), blurRadius: 10)],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Order Summary', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 12),
                      _row('Items (${provider.cartItemCount})', '₹${provider.cartTotal.toInt()}'),
                      _row('Delivery', 'FREE'),
                      const Divider(),
                      _row('Total', '₹${provider.cartTotal.toInt()}', isBold: true),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Pay Now button
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity, height: 56,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: GlowCartColors.pinkGradient,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: GlowCartColors.deepRose.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 6))],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    provider.clearCart();
                    Navigator.pushNamedAndRemoveUntil(context, '/order-success', (r) => false);
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                  child: Text('Pay ₹${provider.cartTotal.toInt()} 💖', style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600, color: Colors.white)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String l, String r, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(l, style: GoogleFonts.poppins(fontSize: 14, color: isBold ? null : GlowCartColors.greyText, fontWeight: isBold ? FontWeight.w600 : null)),
          Text(r, style: GoogleFonts.poppins(fontSize: 14, color: r == 'FREE' ? GlowCartColors.success : (isBold ? GlowCartColors.deepRose : null), fontWeight: isBold ? FontWeight.bold : FontWeight.w500)),
        ],
      ),
    );
  }
}
