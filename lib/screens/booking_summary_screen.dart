import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class BookingSummaryScreen extends StatefulWidget {
  static const String routeName = '/booking-summary';

  const BookingSummaryScreen({super.key});

  @override
  State<BookingSummaryScreen> createState() => _BookingSummaryScreenState();
}

class _BookingSummaryScreenState extends State<BookingSummaryScreen> {
  bool isEditMode = false;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final mainColor = const Color(0xFF6A2DE6);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Keranjang',
          style: GoogleFonts.poppins(
              fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon:
              const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          GestureDetector(
            onTap: () => setState(() => isEditMode = !isEditMode),
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                isEditMode ? "Selesai" : "Edit",
                style: GoogleFonts.poppins(
                    color: mainColor,
                    fontSize: 15,
                    fontWeight: FontWeight.w500),
              ),
            ),
          )
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: cart.items.values
                  .map((item) => _buildCartItem(item, mainColor))
                  .toList(),
            ),
          ),

          // -------------------- Bottom Bar --------------------
          _bottomBar(mainColor, cart),
        ],
      ),
    );
  }

  // ---------------- CART ITEM DESIGN ------------------
  Widget _buildCartItem(item, Color mainColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            blurRadius: 7,
            offset: const Offset(0, 3),
            color: Colors.black.withOpacity(0.07),
          ),
        ],
      ),
      child: Row(
        children: [
          // Checkbox
          Container(
            width: 22,
            height: 22,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black54),
            ),
          ),

          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              item.menuItem.imagePath,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 14),

          // Title + Price
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.menuItem.name,
                  style: GoogleFonts.poppins(
                      fontSize: 15, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Text(
                  "Rp.${item.menuItem.price.toStringAsFixed(0)}",
                  style: GoogleFonts.poppins(fontSize: 13),
                ),
              ],
            ),
          ),

          // Qty Button
          Row(
            children: [
              _qtyButton("-", () {}),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  "${item.quantity}",
                  style: GoogleFonts.poppins(
                      fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
              _qtyButton("+", () {}),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------- QTY BUTTON STYLE ----------------
  Widget _qtyButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Colors.black38)),
        child: Center(
          child: Text(text, style: GoogleFonts.poppins(fontSize: 18)),
        ),
      ),
    );
  }

  // ---------------- BOTTOM BAR -----------------
  Widget _bottomBar(Color mainColor, CartProvider cart) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.black12))),
      child: Row(
        children: [
          // Checkbox Semua
          Row(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    border: Border.all(color: Colors.black54)),
              ),
              const SizedBox(width: 8),
              Text("Semua", style: GoogleFonts.poppins(fontSize: 14)),
            ],
          ),

          const Spacer(),

          // Jika Edit Mode → tombol Hapus
          if (isEditMode)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "Hapus",
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600, fontSize: 15),
              ),
            ),
        ],
      ),
    );
  }
}
