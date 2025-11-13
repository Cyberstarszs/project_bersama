import 'dart:async';
import '../models/user_model.dart';
import '../models/menu_item_model.dart';

class MockApiService {
  // Simulasi login dengan Future.delayed
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    // Logika dummy: selalu berhasil
    return UserModel(
      id: '1',
      name: 'Pelanggan Setia',
      email: email,
    );
  }

  Future<UserModel> register(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return UserModel(
      id: '2',
      name: name,
      email: email,
    );
  }

  Future<List<MenuItemModel>> fetchMenuItems() async {
    await Future.delayed(const Duration(milliseconds: 800));
    // Data dummy menu
    return [
      MenuItemModel(
        id: 'm1',
        name: 'Cappuccino Cinta',
        description: 'Kopi dengan sentuhan rasa manis cinta.',
        price: 25000,
        imagePath: 'assets/images/sample_food.png',
        rating: 4.8,
        isFavorite: true,
      ),
      MenuItemModel(
        id: 'm2',
        name: 'Latte Kasih Sayang',
        description: 'Latte lembut untuk menemani obrolan hangat.',
        price: 28000,
        imagePath: 'assets/images/sample_food.png',
        rating: 4.7,
      ),
    ];
  }
}
