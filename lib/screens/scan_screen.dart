import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanScreen extends StatefulWidget {
  static const String routeName = '/scan';

  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  String? lastCode;
  bool isScanned = false;

  final Color mainBrown = const Color(0xFFA9744F); // warna sesuai desain

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
  icon: const Icon(Icons.arrow_back_ios, color: Colors.black87),
  onPressed: () {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/home',     // pastikan sesuai dengan routeName HomeScreen kamu
      (route) => false,
    );
  },
),

        title: Text(
          "Pembayaran",
          style: GoogleFonts.poppins(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // QR BOX
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: mainBrown.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: lastCode == null
                    ? _buildScanner()
                    : _buildQrResultCard(),
              ),

              const SizedBox(height: 24),

              // WALLET & BONUS CARD
              _buildWalletCard(),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // -----------------------------------------------------------
  // QR SCANNER VIEW
  // -----------------------------------------------------------
  Widget _buildScanner() {
    return Column(
      children: [
        SizedBox(
          height: 260,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: MobileScanner(
              onDetect: (capture) {
                if (isScanned) return;
                final barcode = capture.barcodes.first;
                if (barcode.rawValue != null) {
                  setState(() {
                    lastCode = barcode.rawValue;
                    isScanned = true;
                  });
                }
              },
            ),
          ),
        ),

        const SizedBox(height: 20),

        Text(
          "Scan the QR code",
          style: GoogleFonts.poppins(
            fontSize: 16,
            color: Colors.black54,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // -----------------------------------------------------------
  // QR RESULT CARD (SETELAH TERBACA)
  // -----------------------------------------------------------
  Widget _buildQrResultCard() {
    final Color mainBrown = const Color(0xFFA9744F);

    return Column(
      children: [
        // QR IMAGE SIMULASI
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Image.asset(
            "assets/images/qr_placeholder.png", // Ganti ke QR render asli jika ingin
            height: 200,
            width: 200,
          ),
        ),

        const SizedBox(height: 20),

        Text(
          "Scan the QR code",
          style: GoogleFonts.poppins(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          lastCode ?? "",
          style: GoogleFonts.poppins(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  // -----------------------------------------------------------
  // WALLET + BONUS CARD
  // -----------------------------------------------------------
  Widget _buildWalletCard() {
    final Color mainBrown = const Color(0xFFA9744F);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      decoration: BoxDecoration(
        color: mainBrown,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // WALLET
          Column(
            children: [
              Text("Wallet",
                  style: GoogleFonts.poppins(
                      color: Colors.white, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text("210",
                  style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ],
          ),

          Container(
            height: 30,
            width: 1,
            color: Colors.white24,
          ),

          // BONUS
          Column(
            children: [
              Text("Bonuss",
                  style: GoogleFonts.poppins(
                      color: Colors.white, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text("140",
                  style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }
}
