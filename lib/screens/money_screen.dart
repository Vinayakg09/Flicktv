import 'dart:math';
import 'package:confetti/confetti.dart';
import 'package:flicktv_assignment/widgets/common_button.dart';
import 'package:flicktv_assignment/widgets/common_card.dart';
import 'package:flicktv_assignment/widgets/common_circle_button.dart';
import 'package:flicktv_assignment/widgets/gift_card.dart';
import 'package:flicktv_assignment/widgets/wallet_logo.dart';
import 'package:flutter/material.dart';

class MoneyScreen extends StatefulWidget {
  const MoneyScreen({super.key});

  @override
  State<MoneyScreen> createState() => _MoneyScreenState();
}

class _MoneyScreenState extends State<MoneyScreen>
    with TickerProviderStateMixin {
  late ConfettiController _confettiLeft;
  late ConfettiController _confettiRight;

  late AnimationController _logoCtrl;
  late AnimationController _floatCtrl;
  late AnimationController _textCtrl;
  late AnimationController _cardsCtrl;
  late AnimationController _bottomCtrl;

  late Animation<double> _logoY;
  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;

  late Animation<double> _blinkitOpacity;
  late Animation<double> _blinkitY;
  late Animation<double> _moneyOpacity;
  late Animation<double> _moneyScale;

  late Animation<double> _card1Opacity;
  late Animation<double> _card1Offset;
  late Animation<double> _card2Opacity;
  late Animation<double> _card2Offset;
  late Animation<double> _card3Opacity;
  late Animation<double> _card3Offset;

  late Animation<double> _bottomOpacity;
  late Animation<double> _bottomOffset;

  bool _logoAnimDone = false;

  static const _confettiColors = [
    Color(0xFFFF3B5C),
    Color(0xFF3B82F6),
    Color(0xFF22C55E),
    Color(0xFFFFD700),
    Color(0xFFBF5AF2),
    Color(0xFF00CFFF),
    Color(0xFFFF9F0A),
  ];

  @override
  void initState() {
    super.initState();
    _confettiLeft = ConfettiController(duration: const Duration(seconds: 6));
    _confettiRight = ConfettiController(duration: const Duration(seconds: 6));
    _setupAnims();
    _playSequence();
  }

  void _setupAnims() {
    _logoCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _logoY = Tween<double>(begin: 200.0, end: 0.0).animate(
      CurvedAnimation(parent: _logoCtrl, curve: Curves.easeOutCubic),
    );

    _logoScale = TweenSequence([
      TweenSequenceItem(
        tween: Tween(begin: 0.3, end: 1.12)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 65,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.12, end: 0.96)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 20,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 0.96, end: 1.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 15,
      ),
    ]).animate(_logoCtrl);

    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoCtrl,
        curve: const Interval(0.0, 0.3, curve: Curves.easeIn),
      ),
    );

    _floatCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _textCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );

    _blinkitY = Tween<double>(begin: 25.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _textCtrl,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
    _blinkitOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textCtrl,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
      ),
    );

    _moneyScale = TweenSequence([
      TweenSequenceItem(
        tween: Tween(begin: 0.5, end: 1.1)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 70,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.1, end: 1.0)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 30,
      ),
    ]).animate(
      CurvedAnimation(
        parent: _textCtrl,
        curve: const Interval(0.2, 1.0),
      ),
    );
    _moneyOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textCtrl,
        curve: const Interval(0.2, 0.65, curve: Curves.easeOut),
      ),
    );

    _cardsCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _card1Opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _cardsCtrl,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );
    _card1Offset = Tween<double>(begin: 60.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _cardsCtrl,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOut),
      ),
    );

    _card2Opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _cardsCtrl,
        curve: const Interval(0.25, 0.72, curve: Curves.easeOut),
      ),
    );
    _card2Offset = Tween<double>(begin: 60.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _cardsCtrl,
        curve: const Interval(0.25, 0.78, curve: Curves.easeOut),
      ),
    );

    _card3Opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _cardsCtrl,
        curve: const Interval(0.5, 0.95, curve: Curves.easeOut),
      ),
    );
    _card3Offset = Tween<double>(begin: 60.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _cardsCtrl,
        curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
      ),
    );

    _bottomCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _bottomOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _bottomCtrl, curve: Curves.easeOut),
    );
    _bottomOffset = Tween<double>(begin: 40.0, end: 0.0).animate(
      CurvedAnimation(parent: _bottomCtrl, curve: Curves.easeOut),
    );
  }

  Future<void> _playSequence() async {
    await Future.delayed(const Duration(milliseconds: 150));
    if (!mounted) return;
    _confettiLeft.play();
    _confettiRight.play();

    await Future.delayed(const Duration(milliseconds: 250));
    if (!mounted) return;
    _logoCtrl.forward().then((_) {
      if (!mounted) return;
      setState(() => _logoAnimDone = true);
      _floatCtrl.repeat(reverse: true);
    });

    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    _textCtrl.forward();

    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    _cardsCtrl.forward();

    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    _bottomCtrl.forward();
  }

  @override
  void dispose() {
    _confettiLeft.dispose();
    _confettiRight.dispose();
    _logoCtrl.dispose();
    _floatCtrl.dispose();
    _textCtrl.dispose();
    _cardsCtrl.dispose();
    _bottomCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenH = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.3, 1.0],
                colors: [
                  Color(0xFF1C1600),
                  Color(0xFF0E0E0E),
                  Color(0xFF080808),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: screenH * 0.22,
            child: CustomPaint(painter: _DotGridPainter()),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: ConfettiWidget(
              confettiController: _confettiLeft,
              blastDirection: -pi / 3,
              emissionFrequency: 0.015,
              numberOfParticles: 2,
              gravity: 0.25,
              minBlastForce: 18,
              maxBlastForce: 28,
              particleDrag: 0.03,
              colors: _confettiColors,
              createParticlePath: _confettiShape,
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: ConfettiWidget(
              confettiController: _confettiRight,
              blastDirection: -3 * pi / 4,
              emissionFrequency: 0.015,
              numberOfParticles: 2,
              gravity: 0.25,
              minBlastForce: 18,
              maxBlastForce: 28,
              particleDrag: 0.03,
              colors: _confettiColors,
              createParticlePath: _confettiShape,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CommonCircleButton(
                        icon: Icons.arrow_back_ios_new_rounded,
                        onTap: () {},
                      ),
                      CommonCircleButton(
                        icon: Icons.settings_outlined,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          AnimatedBuilder(
                            animation: Listenable.merge(
                              [_logoCtrl, _floatCtrl],
                            ),
                            builder: (context, child) {
                              final floatOffset = Tween<double>(
                                begin: 0.0,
                                end: -10.0,
                              )
                                  .animate(CurvedAnimation(
                                    parent: _floatCtrl,
                                    curve: Curves.easeInOut,
                                  ))
                                  .value;

                              final yOffset =
                                  _logoAnimDone ? floatOffset : _logoY.value;

                              return Opacity(
                                opacity:
                                    _logoAnimDone ? 1.0 : _logoOpacity.value,
                                child: Transform.translate(
                                  offset: Offset(0, yOffset),
                                  child: Transform.rotate(
                                    angle: -0.4,
                                    child: Transform.scale(
                                      scale: _logoAnimDone
                                          ? 1.0
                                          : _logoScale.value,
                                      child: const WalletLogo(size: 114),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                          AnimatedBuilder(
                            animation: _textCtrl,
                            builder: (context, child) {
                              return Column(
                                children: [
                                  Opacity(
                                    opacity: _blinkitOpacity.value,
                                    child: Transform.translate(
                                      offset: Offset(0, _blinkitY.value),
                                      child: Text(
                                        'blinkit',
                                        style: TextStyle(
                                          color: Colors.white.withValues(
                                            alpha: 0.88,
                                          ),
                                          fontSize: 30,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Opacity(
                                    opacity: _moneyOpacity.value,
                                    child: Transform.scale(
                                      scale: _moneyScale.value,
                                      child: const Text(
                                        'MONEY',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 56,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 32),
                          AnimatedBuilder(
                            animation: _cardsCtrl,
                            builder: (context, child) {
                              return Column(
                                children: [
                                  _slideCard(
                                    opacity: _card1Opacity.value,
                                    offsetY: _card1Offset.value,
                                    child: const CommonCard(
                                      icon: Icons.touch_app_rounded,
                                      title: 'Single tap payments',
                                      subtitle:
                                          'Enjoy seamless payments without the wait for OTPs',
                                    ),
                                  ),
                                  _slideCard(
                                    opacity: _card2Opacity.value,
                                    offsetY: _card2Offset.value,
                                    child: const CommonCard(
                                      icon: Icons.signal_wifi_4_bar_rounded,
                                      title: 'Zero failures',
                                      subtitle:
                                          'Zero payment failures ensure you never miss an order',
                                    ),
                                  ),
                                  _slideCard(
                                    opacity: _card3Opacity.value,
                                    offsetY: _card3Offset.value,
                                    child: const CommonCard(
                                      icon: Icons.currency_rupee_rounded,
                                      title: 'Real-time refunds',
                                      subtitle:
                                          'No need to wait for refunds. Blinkit Money refunds are instant!',
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 8),
                          AnimatedBuilder(
                            animation: _bottomCtrl,
                            builder: (context, child) {
                              return Opacity(
                                opacity: _bottomOpacity.value,
                                child: Transform.translate(
                                  offset: Offset(0, _bottomOffset.value),
                                  child: Column(
                                    children: [
                                      const CommonButton(),
                                      const SizedBox(height: 12),
                                      const GiftCard(),
                                      const SizedBox(height: 22),
                                      Text(
                                        'Enjoy seamless one tap payments',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.white.withValues(
                                            alpha: 0.3,
                                          ),
                                          fontSize: 35,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _slideCard({
    required double opacity,
    required double offsetY,
    required Widget child,
  }) {
    return Transform.translate(
      offset: Offset(0, offsetY),
      child: Opacity(
        opacity: opacity.clamp(0.0, 1.0),
        child: child,
      ),
    );
  }

  static Path _confettiShape(Size size) {
    return Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width * 0.55, size.height * 0.28),
        const Radius.circular(2),
      ));
  }
}

class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFAA8C00).withValues(alpha: 0.28)
      ..style = PaintingStyle.fill;
    const step = 14.0;
    for (double x = 0; x < size.width; x += step) {
      for (double y = 0; y < size.height; y += step) {
        canvas.drawCircle(Offset(x, y), 1.7, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}
