import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/tokens/primitives.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(milliseconds: 1800));
    if (mounted) context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Primitives.shahidBg,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width : 72,
              height: 72,
              decoration: BoxDecoration(
                color       : Primitives.shahidBlue,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.play_arrow,
                  color: Colors.white, size: 44),
            ),
            const SizedBox(height: 20),
            const Text(
              'MurjanFlix',
              style: TextStyle(
                color        : Primitives.shahidText,
                fontSize     : 30,
                fontWeight   : FontWeight.w900,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Video Online Desktop X',
              style: TextStyle(
                color        : Primitives.shahidTextMuted,
                fontSize     : 12,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
