import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../providers/booking_provider.dart';

class BookingActivityScreen extends StatelessWidget {
  static const String routeName = '/booking-activity';

  const BookingActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookings = context.watch<BookingProvider>().bookings;
    final mainColor = const Color(0xFF6A2DE6);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Keranjang',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Text(
              "Edit",
              style: GoogleFonts.poppins(
                color: Colors.black87,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: bookings.isEmpty
                ? Center(
                    child: Text(
                      'Belum ada aktivitas booking',
                      style: GoogleFonts.poppins(),
                    ),
                  )
                : ListView.builder(
                    itemCount: bookings.length,
                    padding: const EdgeInsets.all(16),
                    itemBuilder: (_, index) {
                      final b = bookings[index];
                      return _buildCartItem(b, mainColor);
                    },
                  ),
          ),

          // -------------------- Bottom Checkout Bar --------------------
          _buildCheckoutBar(mainColor),
        ],
      ),
    );
  }

  // ----------------------- ITEM CARD -----------------------
  Widget _buildCartItem(b, Color mainColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          // ------------------ CIRCLE SELECT ------------------
          Container(
            width: 22,
            height: 22,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: mainColor, width: 2),
            ),
          ),

          // ------------------ IMAGE ------------------
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              "assets/images/default_food.png",
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          // ------------------ TITLE + PRICE ------------------
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Meja ${b.tableNumber} - ${b.guestCount} orang',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Rp ${b.totalPrice.toStringAsFixed(0)}',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),

          // ------------------ + - BUTTONS ------------------
          Row(
            children: [
            // MINUS
              _circleBtn("-", onTap: () {}),

              const SizedBox(width: 12),

              Text(
                "1",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(width: 12),

              // PLUS
              _circleBtn("+", onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }

  // ----------------- REUSABLE CIRCLE BUTTON -----------------
  Widget _circleBtn(String text, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.black26),
        ),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.poppins(fontSize: 16),
          ),
        ),
      ),
    );
  }

  // ----------------- CHECKOUT BAR -----------------
  Widget _buildCheckoutBar(Color btnColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.black12)),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Row(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Colors.black54),
                ),
              ),
              const SizedBox(width: 8),
              const Text("Semua"),
            ],
          ),

          const Spacer(),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
            decoration: BoxDecoration(
              color: btnColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              "Checkout",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
