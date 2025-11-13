import 'package:flutter/material.dart';

class HelpScreen extends StatelessWidget {
  static const String routeName = '/help';

  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
        title: const Text(
          'Bantuan',
          style: TextStyle(
            fontFamily: "Poppins",
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // ===========================
            // HEADER FAQ
            // ===========================
            const Text(
              'FAQ',
              style: TextStyle(
                fontSize: 20,
                fontFamily: "Poppins",
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // ===========================
            // CARD 1
            // ===========================
            _faqCard(
              title: "Bagaimana cara melakukan booking?",
              content:
                  "Anda dapat memilih tanggal, waktu, meja, lalu lanjut ke ringkasan.",
            ),

            const SizedBox(height: 12),

            // ===========================
            // CARD 2
            // ===========================
            _faqCard(
              title: "Bagaimana cara scan pembayaran?",
              content: "Gunakan fitur Scan pada menu bawah aplikasi.",
            ),

            const SizedBox(height: 24),

            // ===========================
            // KONTAK BANTUAN
            // ===========================
            const Text(
              'Kontak Bantuan',
              style: TextStyle(
                fontSize: 20,
                fontFamily: "Poppins",
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            _contactItem("Email", "support@cintanyadisini.com",
                icon: Icons.email_outlined),
            const SizedBox(height: 12),
            _contactItem("Telepon", "+62 812-3456-7890",
                icon: Icons.phone_outlined),
          ],
        ),
      ),
    );
  }

  // =======================================================
  // WIDGET: FAQ CARD
  // =======================================================
  Widget _faqCard({required String title, required String content}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xfff7f7f7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontFamily: "Poppins",
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            content,
            style: const TextStyle(
              fontFamily: "Poppins",
              fontSize: 13,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // =======================================================
  // WIDGET: CONTACT INFO
  // =======================================================
  Widget _contactItem(String label, String value, {required IconData icon}) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xfffdfdfd),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFF6A2DE6)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontFamily: "Poppins",
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontFamily: "Poppins",
                  fontSize: 13,
                  color: Colors.black87,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
