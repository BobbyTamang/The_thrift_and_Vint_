import 'package:material_ui/material_ui.dart';

import '../main.dart';
import '../theme.dart';
import '../widgets/common.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  double _opacity = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 120), () {
      if (mounted) setState(() => _opacity = 1);
    });
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, Routes.onboarding);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF7F3ED), Color(0xFFE8D7C8)],
          ),
        ),
        child: Center(
          child: AnimatedOpacity(
            opacity: _opacity,
            duration: const Duration(milliseconds: 900),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 74,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.checkroom_rounded,
                      size: 76, color: AppColors.orange),
                ),
                SizedBox(height: 28),
                BrandTitle(size: 38),
                SizedBox(height: 10),
                Text('GOOD FINDS. SMALLER FOOTPRINT.',
                    style: TextStyle(
                        color: AppColors.rust,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.8)),
                SizedBox(height: 42),
                SizedBox(
                  width: 26,
                  height: 26,
                  child: CircularProgressIndicator(
                      strokeWidth: 2.5, color: AppColors.orange),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
