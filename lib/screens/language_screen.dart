import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/locale_provider.dart';

class LanguageScreen extends StatefulWidget {
  static const String routeName = '/language';

  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  TextEditingController searchC = TextEditingController();

  final List<Map<String, dynamic>> languages = [
    {"name": "Arabic", "code": "ar"},
    {"name": "Dutch", "code": "nl"},
    {"name": "Bengali", "code": "bn"},
    {"name": "Chinese", "code": "zh"},
    {"name": "Filipino", "code": "tl"},
    {"name": "Hindi", "code": "hi"},
    {"name": "English", "code": "en"},
    {"name": "Italian", "code": "it"},
    {"name": "Indonesia", "code": "id"},
  ];

  @override
  Widget build(BuildContext context) {
    final localeProvider = context.watch<LocaleProvider>();
    final current = localeProvider.locale.languageCode;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Translate From",
          style: TextStyle(
            fontFamily: "Poppins",
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search Bar
            Container(
              height: 45,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xfff2f2f2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: searchC,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search Language",
                  hintStyle: TextStyle(
                    fontFamily: "Poppins",
                    color: Colors.grey,
                  ),
                  prefixIcon: Icon(Icons.search, size: 22),
                ),
                onChanged: (v) => setState(() {}),
              ),
            ),

            const SizedBox(height: 16),

            // Language List
            Expanded(
              child: ListView(
                children: languages
                    .where((lang) => lang["name"]
                        .toLowerCase()
                        .contains(searchC.text.toLowerCase()))
                    .map(
                  (lang) {
                    bool isSelected = current == lang["code"];

                    return GestureDetector(
                      onTap: () {
                        localeProvider.setLocale(Locale(lang["code"]));
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(
                            vertical: 14, horizontal: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color:
                                isSelected ? const Color(0xFF6A2DE6) : Colors.grey.shade400,
                            width: 1.5,
                          ),
                          color: isSelected
                              ? const Color(0xFFEDE3FF)
                              : Colors.white,
                        ),
                        child: Text(
                          lang["name"],
                          style: const TextStyle(
                            fontFamily: "Poppins",
                            fontSize: 16,
                          ),
                        ),
                      ),
                    );
                  },
                ).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
