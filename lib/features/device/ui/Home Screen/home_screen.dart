import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:q_vault/features/device/RadarPainter.dart';
import 'package:q_vault/features/device/contoller/BleController.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "/home";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with TickerProviderStateMixin {

  late final BleController controller;

  late AnimationController radarController;
  late Animation<double> radarAnim;

  late AnimationController glowController;
  late Animation<double> glowAnim;

  double unlockScale = 1.0;
  double resetScale = 1.0;

  double unlockGlow = 0.25;
  double resetGlow = 0.15;

  @override
  void initState() {
    super.initState();

    controller = BleController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.init(
        onLog: (msg) {
          if (!mounted) return;
          showMsg(msg);
        },
      );
    });

    radarController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    radarAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: radarController, curve: Curves.linear),
    );

    glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    glowAnim = Tween<double>(begin: 0.2, end: 0.6).animate(
      CurvedAnimation(parent: glowController, curve: Curves.easeInOut),
    );
  }

  void showMsg(String msg, {bool isError = false}) {
    if (!mounted) return;

    final color = isError
        ? const Color(0xffFF3B3B)
        : const Color(0xff00E5FF);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          backgroundColor: Colors.transparent,
          elevation: 0,
          duration: const Duration(milliseconds: 1300),

          content: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: const Color(0xff0B0F14).withOpacity(0.98),
              border: Border.all(
                color: color.withOpacity(0.9),
                width: 1.4,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.45),
                  blurRadius: 22,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(
                  isError ? Icons.error_outline : Icons.verified,
                  color: color,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    msg,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
  }

  @override
  void dispose() {
    radarController.dispose();
    glowController.dispose();
    controller.dispose();
    super.dispose();
  }

  void press(VoidCallback action, bool unlock) async {
    HapticFeedback.lightImpact();

    setState(() {
      if (unlock) {
        unlockScale = 0.85;
        unlockGlow = 0.7;
      } else {
        resetScale = 0.85;
        resetGlow = 0.6;
      }
    });

    await Future.delayed(const Duration(milliseconds: 120));

    setState(() {
      unlockScale = 1.0;
      resetScale = 1.0;
      unlockGlow = 0.25;
      resetGlow = 0.15;
    });

    action();
  }

  void _handleUnlock() {
    if (!controller.connected || controller.loading) {
      showMsg("Device not ready", isError: true);
      return;
    }
    press(controller.unlock, true);
  }

  void _handleReset() {
    if (!controller.connected || controller.loading) {
      showMsg("Device not ready", isError: true);
      return;
    }
    press(controller.reset, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff05060A),

      body: Stack(
        children: [

          /// 🌌 BACKGROUND GLOW
          AnimatedBuilder(
            animation: glowAnim,
            builder: (context, _) {
              return Container(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 1.2,
                    colors: [
                      Colors.cyanAccent.withOpacity(glowAnim.value * 0.25),
                      const Color(0xff05060A),
                    ],
                  ),
                ),
              );
            },
          ),

          SafeArea(
            child: AnimatedBuilder(
              animation: controller,
              builder: (context, _) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "Q-VAULT",
                        style: TextStyle(
                          color: Color(0xff00E5FF),
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 3,
                        ),
                      ),

                      const SizedBox(height: 24),

                      /// STATUS CARD
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26),
                          color: const Color(0xff0D111A),
                        ),
                        child: Row(
                          children: [

                            Container(
                              height: 60,
                              width: 60,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: controller.loading
                                    ? Colors.orange.withOpacity(0.2)
                                    : controller.connected
                                    ? Colors.green.withOpacity(0.2)
                                    : Colors.red.withOpacity(0.2),
                              ),
                              child: const Icon(
                                Icons.bluetooth_connected,
                                color: Colors.cyanAccent,
                              ),
                            ),

                            const SizedBox(width: 14),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "DEVICE STATUS",
                                    style: TextStyle(
                                      color: Colors.white54,
                                      fontSize: 11,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    controller.loading
                                        ? "SCANNING..."
                                        : controller.connected
                                        ? "CONNECTED"
                                        : "SEARCHING...",
                                    style: TextStyle(
                                      color: controller.loading
                                          ? Colors.orangeAccent
                                          : controller.connected
                                          ? Colors.cyanAccent
                                          : Colors.redAccent,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Spacer(),

                      Stack(
                        alignment: Alignment.center,
                        children: [

                          AnimatedBuilder(
                            animation: radarAnim,
                            builder: (context, _) {
                              return CustomPaint(
                                painter: RadarPainter(radarAnim.value),
                                size: const Size(320, 320),
                              );
                            },
                          ),

                          GestureDetector(
                            onTap: _handleUnlock,
                            child: AnimatedScale(
                              scale: unlockScale,
                              duration: const Duration(milliseconds: 120),
                              child: Container(
                                height: 150,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(40),
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xff00F5FF),
                                      Color(0xff0066FF),
                                      Color(0xff7A00FF),
                                    ],
                                  ),
                                ),
                                child: const Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.lock_open,
                                        color: Colors.white, size: 72),
                                    SizedBox(height: 10),
                                    Text(
                                      "UNLOCK DEVICE",
                                      style: TextStyle(
                                          color: Colors.white, fontSize: 20),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      GestureDetector(
                        onTap: _handleReset,
                        child: AnimatedScale(
                          scale: resetScale,
                          duration: const Duration(milliseconds: 120),
                          child: Container(
                            height: 60,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xffFF4D4D),
                                  Color(0xffFF8A00),
                                ],
                              ),
                            ),
                            child: const Center(
                              child: Text(
                                "RESET DEVICE",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 80),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}