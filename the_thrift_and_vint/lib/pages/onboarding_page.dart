import 'package:material_ui/material_ui.dart';

import '../main.dart';
import '../theme.dart';
import '../widgets/common.dart';

const slides = [
  (
    Icons.checkroom_rounded,
    'Discover pre-loved finds',
    'Browse vintage and thrifted pieces chosen by the community.'
  ),
  (
    Icons.sell_outlined,
    'Sell what you no longer wear',
    'List an item in minutes and give your clothes a second life.'
  ),
  (
    Icons.eco_outlined,
    'Join the circle',
    'Good finds. Smaller footprint. Create your account today.'
  ),
];

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _page = 0;

  void _goToLogin() =>
      Navigator.pushReplacementNamed(context, Routes.login);

  void _next() {
    if (_page == slides.length - 1) {
      _goToLogin();
    } else {
      _controller.nextPage(
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                  onPressed: _goToLogin,
                  child: const Text('Skip',
                      style: TextStyle(color: AppColors.rust))),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: slides.length,
                onPageChanged: (index) => setState(() => _page = index),
                itemBuilder: (_, index) {
                  final (icon, title, text) = slides[index];
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(30, 20, 30, 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 180,
                          height: 180,
                          decoration: const BoxDecoration(
                            color: Color(0xFFE7D8CC),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(icon,
                              size: 88, color: AppColors.rust),
                        ),
                        const SizedBox(height: 38),
                        Text(title,
                            textAlign: TextAlign.center,
                            style: AppTheme.brand(size: 30)),
                        const SizedBox(height: 14),
                        Text(text,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                color: AppColors.muted,
                                fontSize: 15,
                                height: 1.55)),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < slides.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _page ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _page
                          ? AppColors.orange
                          : AppColors.divider,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 28),
              child: Row(
                children: [
                  if (_page > 0) ...[
                    IconButton(
                      onPressed: () => _controller.previousPage(
                          duration: const Duration(milliseconds: 320),
                          curve: Curves.easeOutCubic),
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: PrimaryButton(
                      label: _page == slides.length - 1
                          ? 'Get started'
                          : 'Next',
                      onPressed: _next,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
