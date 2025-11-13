class UserModel {
  final String id;
  final String name;
  final String email;
  final String? phone;

  // Tambahan agar tidak error di ProfileScreen
  final String? address;
  final String? gender;
  final String? birthDate;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.address,
    this.gender,
    this.birthDate,
  });

  // Jika nanti kamu perlu fromJson / toJson tinggal tambahkan di sini
}
