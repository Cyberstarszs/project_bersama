import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/menu_item_model.dart';
import '../providers/cart_provider.dart';

class FavoriteScreen extends StatefulWidget {
  static const String routeName = '/favorite';

  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    final List<Map<String, dynamic>> currentList =
        _selectedTab == 0 ? dummyDrinks : dummyFood;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text(
          "Favorite",
          style: GoogleFonts.poppins(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
          ),
        ),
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


        // =======================
        //  CART ICON + BADGE
        // =======================
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, '/cart');
              },
              child: Stack(
                alignment: Alignment.topRight,
                children: [
                  const Icon(
                    Icons.shopping_cart_outlined,
                    color: Colors.black87,
                    size: 28,
                  ),

                  // Badge jumlah item cart
                  if (cart.items.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        cart.items.length.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildCategoryButton("Drinks", 0),
                _buildCategoryButton("Food", 1),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              "Most Popular",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.only(bottom: 16),
                physics: const BouncingScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.72,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: currentList.length,
                itemBuilder: (_, index) {
                  final data = currentList[index];

                  final menuItem = MenuItemModel(
                    id: data["id"],
                    name: data["name"],
                    description: "Favorite item",
                    price: (data["price"] as num).toDouble(),
                    imagePath: data["image"],
                    rating: double.parse(data["rating"]),
                  );

                  return _buildMenuCard(menuItem, () {
                    cart.addToCart(menuItem);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${menuItem.name} ditambahkan ke keranjang"),
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryButton(String label, int index) {
    final bool active = _selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF6A2DE6) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF6A2DE6), width: 1.2),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.poppins(
                color: active ? Colors.white : const Color(0xFF6A2DE6),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(MenuItemModel item, VoidCallback onAdd) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            child: Image.asset(
              item.imagePath,
              height: 130,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            "Rp. ${item.price.toInt()}",
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 4),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, size: 16, color: Colors.orange),
              const SizedBox(width: 4),
              Text(
                item.rating.toString(),
                style: GoogleFonts.poppins(fontSize: 12),
              ),
            ],
          ),

          const Spacer(),

          Align(
            alignment: Alignment.bottomRight,
            child: GestureDetector(
              onTap: onAdd,
              child: Container(
                margin: const EdgeInsets.only(right: 8, bottom: 8),
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF6A2DE6),
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =================================================================
// Dummy Data
// =================================================================

final List<Map<String, dynamic>> dummyDrinks = [
  {"id": "d1", "image": "assets/images/drink1.png", "name": "Cappuccino Coffee", "price": 15000, "rating": "4.9"},
  {"id": "d2", "image": "assets/images/drink2.png", "name": "Black Coffee", "price": 13000, "rating": "4.8"},
  {"id": "d3", "image": "assets/images/drink3.png", "name": "Full Cream Coffee", "price": 19000, "rating": "4.8"},
  {"id": "d4", "image": "assets/images/drink4.png", "name": "Caramel Latte", "price": 17000, "rating": "4.9"},
];

final List<Map<String, dynamic>> dummyFood = [
  {"id": "f1", "image": "assets/images/food1.png", "name": "Burger", "price": 25000, "rating": "4.7"},
  {"id": "f2", "image": "assets/images/food2.png", "name": "Sandwich", "price": 20000, "rating": "4.6"},
  {"id": "f3", "image": "assets/images/food3.png", "name": "French Fries", "price": 15000, "rating": "4.8"},
  {"id": "f4", "image": "assets/images/food4.png", "name": "Chicken Wings", "price": 30000, "rating": "4.9"},
];
