import 'package:flutter/material.dart';
import '../models/menu_item_model.dart';
import '../services/mock_api_service.dart';
import '../widgets/bottom_nav_bar.dart';

import 'favorite_screen.dart';
import 'scan_screen.dart';
import 'booking_screen.dart';
import 'profile_screen.dart';
import 'language_screen.dart';
import 'settings_screen.dart';
import 'help_screen.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final _api = MockApiService();
  late Future<List<MenuItemModel>> _menuFuture;

  @override
  void initState() {
    super.initState();
    _menuFuture = _api.fetchMenuItems();
  }

  Widget _buildHomeContent(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        const SizedBox(height: 12),
        FutureBuilder<List<MenuItemModel>>(
          future: _menuFuture,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final items = snapshot.data!;
            final firstSix = items.take(6).toList();

            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: firstSix.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (_, i) {
                final item = firstSix[i];
                return Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xfffdf7f3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.asset(item.imagePath, fit: BoxFit.contain),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.name,
                        style: const TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        "Rp. ${item.price}",
                        style: const TextStyle(
                          fontFamily: "Poppins",
                          fontSize: 11,
                          color: Colors.black54,
                        ),
                      )
                    ],
                  ),
                );
              },
            );
          },
        ),
        const SizedBox(height: 24),
        const Text(
          "Places",
          style: TextStyle(
            fontFamily: "Poppins",
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  "assets/images/place1.png",
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  "assets/images/place2.png",
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          "Best Prices %",
          style: TextStyle(
            fontFamily: "Poppins",
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 140,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _bestPriceCard(
                  "Drink Coca-Cola", "Rp. 12.000", "assets/images/drink1.png"),
              _bestPriceCard(
                  "French Fries", "Rp. 14.000", "assets/images/fries.png"),
              _bestPriceCard(
                  "Mojito", "Rp. 13.000", "assets/images/mojito.png"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _bestPriceCard(String title, String price, String img) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: const Color(0xfff2f8fc),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          Expanded(child: Image.asset(img)),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(
              fontFamily: "Poppins",
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            price,
            style: const TextStyle(
              fontFamily: "Poppins",
              fontSize: 11,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    switch (_currentIndex) {
      case 0:
        return _buildHomeContent(context);
      case 1:
        return const FavoriteScreen();
      case 2:
        return const ScanScreen();
      case 3:
        return const BookingScreen();
      case 4:
        return const ProfileScreen();
      default:
        return _buildHomeContent(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _currentIndex == 0
          ? AppBar(
              backgroundColor: Colors.white,
              elevation: 0.7,
              centerTitle: true,
              title: const Text(
                "Cinta",
                style: TextStyle(
                  fontFamily: "Poppins",
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.black,
                ),
              ),
              leading: Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu, color: Colors.black),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: IconButton(
                    icon: const Icon(Icons.shopping_cart_outlined,
                        color: Colors.black),
                    onPressed: () {
                      Navigator.pushNamed(context, CartScreen.routeName);
                    },
                  ),
                )
              ],
            )
          : null,
      drawer: _currentIndex == 0 ? _buildDrawer(context) : null,
      body: _buildBody(context),
      bottomNavigationBar: CafeBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _drawerItem(
                icon: Icons.home,
                label: "Home",
                onTap: () => Navigator.pushReplacementNamed(
                    context, HomeScreen.routeName),
              ),
              const SizedBox(height: 12),
              _drawerItem(
                icon: Icons.person,
                label: "Profile",
                onTap: () =>
                    Navigator.pushNamed(context, ProfileScreen.routeName),
              ),
              const SizedBox(height: 12),
              _drawerItem(
                icon: Icons.language,
                label: "Language",
                onTap: () =>
                    Navigator.pushNamed(context, LanguageScreen.routeName),
              ),
              const SizedBox(height: 12),
              _drawerItem(
                icon: Icons.settings,
                label: "Setting",
                onTap: () =>
                    Navigator.pushNamed(context, SettingsScreen.routeName),
              ),
              const SizedBox(height: 12),
              _drawerItem(
                icon: Icons.help_outline,
                label: "Bantuan",
                onTap: () => Navigator.pushNamed(context, HelpScreen.routeName),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6A2DE6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/login',
                      (_) => false,
                    );
                  },
                  child: const Text(
                    "Logout",
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontSize: 15,
                      color: Colors.white,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _drawerItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 22, color: Colors.black87),
          const SizedBox(width: 16),
          Text(
            label,
            style: const TextStyle(
              fontFamily: "Poppins",
              fontSize: 16,
              color: Colors.black87,
            ),
          )
        ],
      ),
    );
  }
}
