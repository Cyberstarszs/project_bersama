import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  static const String routeName = '/profile';

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final mainColor = const Color(0xFF6A2DE6);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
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
          "Profile",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.edit, color: mainColor, size: 22),
            onPressed: () => Navigator.pushNamed(
              context,
              EditProfileScreen.routeName,
            ),
          )
        ],
      ),

      body: user == null
          ? const Center(child: Text("Tidak ada data user"))
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  // ----------- PROFILE AVATAR ----------
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFEFEFEF),
                    ),
                    child: const Icon(Icons.person, size: 70, color: Colors.black54),
                  ),

                  const SizedBox(height: 16),

                  // ----------- NAME -----------
                  Text(
                    user.name,
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ----------- DETAIL CARD -----------
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _infoItem("No.HP", user.phone ?? "-"),
                        _divider(),
                        _infoItem("Alamat", user.address ?? "-"),
                        _divider(),
                        _infoItem("Jenis Kelamin", user.gender ?? "-"),
                        _divider(),
                        _infoItem("Tgl Lahir", user.birthDate ?? "-"),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _infoItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        "$title : $value",
        style: GoogleFonts.poppins(
          fontSize: 15,
          color: Colors.black87,
          height: 1.4,
        ),
      ),
    );
  }

  Widget _divider() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      height: 1,
      width: double.infinity,
      color: Colors.black12,
    );
  }
}
