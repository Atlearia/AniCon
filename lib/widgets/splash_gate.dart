import 'dart:async';
import 'package:flutter/material.dart';
import 'splash_badge.dart';

class SplashGate extends StatefulWidget {
  const SplashGate({super.key, required this.child});

  final Widget child;

  @override
  State<SplashGate> createState() => _SplashGateState();
}

class _SplashGateState extends State<SplashGate> {
  bool _show = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds:  1400), () {
      if (mounted) {
        setState(() => _show = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Stack(
      children:  [
        widget. child,
        IgnorePointer(
          ignoring: ! _show,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 500),
            opacity:  _show ? 1 : 0,
            child: Container(
              decoration:  BoxDecoration(
                gradient: LinearGradient(
                  colors: [scheme.primary. withOpacity(0.18), scheme.secondary.withOpacity(0.18)],
                  begin:  Alignment.topLeft,
                  end:  Alignment.bottomRight,
                ),
              ),
              child:  Center(
                child:  AnimatedScale(
                  duration: const Duration(milliseconds: 700),
                  scale: _show ? 1 : 0.9,
                  curve: Curves.easeOutBack,
                  child: SplashBadge(colors: scheme),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}