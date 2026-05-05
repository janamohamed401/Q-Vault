import 'package:flutter/material.dart';

class CardWidget extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;
  final VoidCallback onTap;

  const CardWidget({
    super.key,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.onTap,
  });

  @override
  State<CardWidget> createState() => _CardWidgetState();
}

class _CardWidgetState extends State<CardWidget> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => isPressed = true);
      },
      onTapUp: (_) {
        setState(() => isPressed = false);
        widget.onTap();
      },
      onTapCancel: () {
        setState(() => isPressed = false);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),

          // 🔥 لون أقوى عند الضغط
          gradient: LinearGradient(
            colors: isPressed
                ? [
              widget.backgroundColor.withOpacity(0.8),
              widget.backgroundColor.withOpacity(0.4),
            ]
                : [
              widget.backgroundColor.withOpacity(0.25),
              widget.backgroundColor.withOpacity(0.05),
            ],
          ),

          border: Border.all(
            color: widget.backgroundColor.withOpacity(0.4),
          ),

          // 🔥 Glow أقوى عند الضغط
          boxShadow: [
            BoxShadow(
              color: widget.backgroundColor.withOpacity(
                  isPressed ? 0.9 : 0.4),
              blurRadius: isPressed ? 35 : 20,
              spreadRadius: isPressed ? 2 : 1,
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedScale(
                scale: isPressed ? 1.2 : 1.0,
                duration: const Duration(milliseconds: 150),
                child: Icon(
                  widget.icon,
                  color: widget.iconColor,
                  size: 40,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}