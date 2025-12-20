import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashBadge extends StatelessWidget {
  const SplashBadge({super. key, required this. colors});
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  const EdgeInsets. all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color:  Colors.black.withOpacity(0.06),
            blurRadius: 24,
            offset:  const Offset(0, 12),
          ),
        ],
        border: Border.all(color: colors.primary. withOpacity(0.2)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize. min,
        children: [
          Container(
            height:  72,
            width:  72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors:  [colors.primary, colors.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child:  const Icon(Icons.star_rounded, size: 42, color: Colors. white),
          ),
          const SizedBox(height: 14),
          Text(
            'Ani Con',
            style:  GoogleFonts.mPlusRounded1c(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: colors.primary,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Cute, cozy con companion',
            style:  GoogleFonts. mPlusRounded1c(
              color: Colors.grey.shade700,
              fontWeight: FontWeight. w600,
            ),
          ),
        ],
      ),
    );
  }
}