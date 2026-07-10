import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

enum ToastType { success, error, warning, normal }

class ToastService {
  static OverlayEntry? _currentOverlay;

  static void show(
      BuildContext context,
      String message, {
        ToastType type = ToastType.normal,
        Duration duration = const Duration(seconds: 2),
      }) {
    _currentOverlay?.remove();

    final overlay = Overlay.of(context);
    if (overlay == null) return;

    Color bgColor;
    IconData icon;

    switch (type) {
      case ToastType.success:
        bgColor = Colors.green;
        icon = Iconsax.tick_circle;
        break;

      case ToastType.error:
        bgColor = Colors.red;
        icon = Iconsax.close_circle;
        break;

      case ToastType.warning:
        bgColor = Colors.orange;
        icon = Iconsax.warning_2;
        break;

      default:
        bgColor = Colors.black87;
        icon = Iconsax.info_circle;
    }

    _currentOverlay = OverlayEntry(
      builder: (_) => _AnimatedToast(
        message: message,
        backgroundColor: bgColor,
        icon: icon,
      ),
    );

    overlay.insert(_currentOverlay!);

    Future.delayed(duration, () {
      _currentOverlay?.remove();
      _currentOverlay = null;
    });
  }
}
class _AnimatedToast extends StatefulWidget {
  final String message;
  final Color backgroundColor;
  final IconData icon;

  const _AnimatedToast({
    required this.message,
    required this.backgroundColor,
    required this.icon,
  });

  @override
  State<_AnimatedToast> createState() => _AnimatedToastState();
}

class _AnimatedToastState extends State<_AnimatedToast>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, -0.4),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _fadeAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 60,
      left: 20,
      right: 20,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: widget.backgroundColor,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(
                    widget.icon,
                    color: Colors.white,
                    size: 20,
                  ),
                  // const SizedBox(width: 2),
                  Expanded(
                    child: Text(
                      widget.message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
