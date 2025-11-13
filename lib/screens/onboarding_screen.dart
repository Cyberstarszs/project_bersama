import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  static const String routeName = '/onboarding';

  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("onboarding_done", true);
  }

  final List<Map<String, String>> pages = [
    {
      "image": "assets/images/caffee1.png",
      "title": "Cafe Cintanya Disini",
      "subtitle": "Rasakan aroma bahagia di setiap tegukan kopi kami",
    },
    {
      "image": "assets/images/caffee2.png",
      "title": "Cafe Shop",
      "subtitle": "Satu cangkir kopi, sejuta cerita baru",
    },
    {
      "image": "assets/images/caffee3.png",
      "title": "Cafe Shop",
      "subtitle": "Satu cangkir kopi, sejuta cerita baru",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            Align(
              alignment: Alignment.centerLeft,
              child: _currentIndex == 0
                  ? const SizedBox(height: 40)
                  : Padding(
                      padding: const EdgeInsets.only(left: 14),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new,
                            size: 22, color: Colors.black87),
                        onPressed: () {
                          _controller.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                    ),
            ),

            Expanded(
              child: PageView.builder(
                controller: _controller,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() => _currentIndex = index);
                },
                itemBuilder: (_, i) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        SizedBox(
                          height: size.height * 0.42,
                          child: Image.asset(
                            pages[i]["image"]!,
                            fit: BoxFit.contain,
                          ),
                        ),

                        const SizedBox(height: 24),

                        Text(
                          pages[i]["title"]!,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            fontFamily: "Poppins",
                            color: Colors.black,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          pages[i]["subtitle"]!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.4,
                            fontFamily: "Poppins",
                            color: Colors.black87,
                          ),
                        ),

                        const SizedBox(height: 40),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            pages.length,
                            (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              height: 6,
                              width: _currentIndex == index ? 24 : 14,
                              decoration: BoxDecoration(
                                color: _currentIndex == index
                                    ? const Color(0xFF6A2DE6)
                                    : Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),

                        const Spacer(),

                        Align(
                          alignment: Alignment.bottomRight,
                          child: Padding(
                            padding: const EdgeInsets.only(
                                right: 20, bottom: 24),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF6A2DE6),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                  vertical: 14,
                                ),
                              ),
                              onPressed: () async {
                                if (_currentIndex ==
                                    pages.length - 1) {
                                  await completeOnboarding();
                                  if (context.mounted) {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      LoginScreen.routeName,
                                    );
                                  }
                                } else {
                                  _controller.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                }
                              },
                              child: const Text(
                                "Next",
                                style: TextStyle(
                                  fontFamily: "Poppins",
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
