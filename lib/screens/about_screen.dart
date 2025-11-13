import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  static const String routeName = '/about';

  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.3,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'Keterangan',
          style: TextStyle(
            fontFamily: "Poppins",
            fontWeight: FontWeight.w700,
            fontSize: 21,
            color: Colors.black,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.black12, width: 0.8),
            boxShadow: [
              BoxShadow(
                blurRadius: 12,
                spreadRadius: 1,
                offset: const Offset(0, 3),
                color: Colors.black.withOpacity(0.06),
              ),
            ],
          ),
          child: const Text(
            'Cafe Cintanya Disini adalah aplikasi pemesanan cafe modern untuk meningkatkan pengalaman pelanggan dalam melakukan booking, memesan menu, hingga pembayaran digital melalui QR scan. Aplikasi ini dibuat sebagai proyek akhir mahasiswa.',
            style: TextStyle(
              fontSize: 16,
              height: 1.6,
              fontFamily: "Poppins",
              fontWeight: FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ),
      ),
    );
  }
}
